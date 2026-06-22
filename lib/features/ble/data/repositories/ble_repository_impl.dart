import 'dart:async';
import 'package:flutter_reactive_ble/flutter_reactive_ble.dart';
import 'package:nmaxnav_flutter/core/error/failures.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart' as app_logger;
import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/ble/data/datasources/ble_datasource.dart';
import 'package:nmaxnav_flutter/features/ble/domain/entities/ble_device.dart';
import 'package:nmaxnav_flutter/features/ble/domain/repositories/ble_repository.dart';

/// Implementation of BLE repository.
/// Provides high-level BLE operations with error handling and state management.
class BLERepositoryImpl implements BLERepository {
  final BLEDatasource _datasource;
  final Logger _logger;

  final _devicesController = StreamController<List<BLEDevice>>.broadcast();
  final _scanResultsController = StreamController<List<BLEDevice>>.broadcast();

  List<BLEDevice> _discoveredDevices = [];
  List<BLEDevice> _cachedDevices = [];
  BLEDevice? _currentDevice;
  Timer? _scanTimeoutTimer;
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;
  BLECallbacks? _callbacks;

  BLERepositoryImpl({
    required BLEDatasource datasource,
    required Logger logger,
  })  : _datasource = datasource,
        _logger = logger;

  @override
  Stream<List<BLEDevice>> scanForDevices({Duration? timeout}) {
    _logger.i('Starting device scan...');

    _discoveredDevices.clear();
    final scanTimeout = timeout ?? BLEConstants.SCAN_TIMEOUT;

    // Set up timeout
    _scanTimeoutTimer?.cancel();
    _scanTimeoutTimer = Timer(scanTimeout, () {
      _logger.i('Scan completed: found ${_discoveredDevices.length} devices');
      _scanResultsController.add(_discoveredDevices);
    });

    return _datasource.scanForDevices(timeout: timeout).map((devices) {
      // Filter supported devices
      final supportedDevices = devices.where((device) => device.isSupported).toList();

      // Update discovered devices list
      for (final device in supportedDevices) {
        if (!_discoveredDevices.any((d) => d.id == device.id)) {
          _discoveredDevices.add(device);
          _callbacks?.onDeviceDiscovered(device);
          _logger.d('Discovered: ${device.name} (${device.id})');
        }
      }

      _devicesController.add(_discoveredDevices);
      return _discoveredDevices;
    }).handleError((error) {
      _logger.e('Scan error: $error');
      return <BLEDevice>[];
    });
  }

  @override
  Future<Result<void>> connectToDevice(String deviceId) async {
    try {
      _logger.i('Connecting to device: $deviceId');

      // Check if we have permission
      final hasPermission = await _datasource.requestPermissions();
      if (!hasPermission) {
        return const BluetoothPermissionFailure('Bluetooth permissions not granted');
      }

      // Find the device in our discovered devices
      final device = _discoveredDevices.cast<BLEDevice?>(
          firstWhere((d) => d.id == deviceId, orElse: () => null));

      if (device == null) {
        return const BLEFailure('Device not found');
      }

      // Check signal strength
      if (!device.hasAcceptableSignal) {
        return Failure(BLEFailure(
          'Signal too weak: ${device.signalStrength} (${device.rssi} dBm)',
        ));
      }

      // Reset reconnect attempts
      _reconnectAttempts = 0;

      // Cancel any pending reconnect
      _reconnectTimer?.cancel();

      // Connect
      await _datasource.connectToDevice(deviceId);
      _currentDevice = device;

      // Request MTU negotiation
      try {
        final mtu = await _datasource.requestMtuSize(BLEConstants.MTU_SIZE);
        _logger.i('MTU negotiated: $mtu');
        _callbacks?.onMtuChanged(mtu);
      } catch (e) {
        _logger.w('MTU negotiation failed: $e');
      }

      // Start heartbeat
      await _datasource.startHeartbeat();

      _callbacks?.onDeviceConnected(deviceId);
      _logger.i('Successfully connected to ${device.name}');

      return const Success(null);

    } catch (error) {
      _logger.e('Connection failed: $error');
      _callbacks?.onConnectionError(deviceId, error.toString());
      _scheduleReconnect(deviceId);
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<void>> disconnectFromDevice() async {
    try {
      _logger.i('Disconnecting from device');

      // Cancel reconnect timer
      _reconnectTimer?.cancel();
      _reconnectAttempts = 0;

      // Stop heartbeat
      await _datasource.stopHeartbeat();

      // Disconnect
      await _datasource.disconnectFromDevice();

      if (_currentDevice != null) {
        _callbacks?.onDeviceDisconnected(_currentDevice!.id);
        _logger.i('Disconnected from ${_currentDevice!.name}');
        _currentDevice = null;
      }

      return const Success(null);

    } catch (error) {
      _logger.e('Disconnect failed: $error');
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Stream<BLEConnectionState> get connectionState => _datasource.connectionState;

  @override
  Future<Result<BLETransmissionResult>> sendNavigationData(NavigationPacket packet) async {
    if (_currentDevice == null || !_datasource.isConnected) {
      return const BLEFailure('No device connected');
    }

    try {
      _logger.d('Sending navigation: ${packet.command} (${packet.distance} km)');

      // Convert packet to bytes
      final bytes = packet.toBytes();

      // Send data
      await _datasource.writeData(bytes);

      _callbacks?.onDataSent(bytes.length);
      _logger.d('Sent ${bytes.length} bytes');

      return Success(BLETransmissionResult.success(
        bytesSent: bytes.length,
        packetsSent: 1,
      ));

    } catch (error) {
      _logger.e('Send failed: $error');
      return Failure(BLETransferFailure(
        'Failed to send navigation data: ${error.toString()}',
      ));
    }
  }

  @override
  Stream<List<int>> get incomingData => _datasource.incomingData;

  @override
  Future<Result<void>> startHeartbeat() async {
    try {
      await _datasource.startHeartbeat();
      return const Success(null);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<void>> stopHeartbeat() async {
    try {
      await _datasource.stopHeartbeat();
      return const Success(null);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  BLEDevice? get currentDevice => _currentDevice;

  @override
  bool get isConnected => _datasource.isConnected;

  @override
  BLEConnectionState get currentState => _datasource.currentState;

  @override
  Future<Result<int>> requestMtuSize(int mtuSize) async {
    try {
      final mtu = await _datasource.requestMtuSize(mtuSize);
      return Success(mtu);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Future<bool> checkPermissions() async {
    return await _datasource.checkPermissions();
  }

  @override
  Future<Result<bool>> requestPermissions() async {
    try {
      final granted = await _datasource.requestPermissions();
      return Success(granted);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Future<List<BLEDevice>> getCachedDevices() async {
    return _cachedDevices;
  }

  @override
  Future<Result<void>> clearCache() async {
    try {
      _cachedDevices.clear();
      _discoveredDevices.clear();
      return const Success(null);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<void>> setFavoriteDevice(String deviceId, bool isFavorite) async {
    try {
      final device = _cachedDevices.firstWhere((d) => d.id == deviceId);
      final updatedDevice = BLEDevice(
        id: device.id,
        name: device.name,
        rssi: device.rssi,
        isConnectable: device.isConnectable,
        isConnected: device.isConnected,
        isFavorite: isFavorite,
        lastConnected: device.lastConnected,
        connectionCount: device.connectionCount,
        serviceUuid: device.serviceUuid,
      );

      // Update in cache
      final index = _cachedDevices.indexWhere((d) => d.id == deviceId);
      if (index >= 0) {
        _cachedDevices[index] = updatedDevice;
      }

      // Update in discovered devices
      final discoveredIndex = _discoveredDevices.indexWhere((d) => d.id == deviceId);
      if (discoveredIndex >= 0) {
        _discoveredDevices[discoveredIndex] = updatedDevice;
      }

      return const Success(null);

    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Future<List<BLEDevice>> getFavoriteDevices() async {
    return _cachedDevices.where((device) => device.isFavorite).toList();
  }

  @override
  Future<BLEDevice?> getLastConnectedDevice() async {
    final connectedDevices = _cachedDevices
        .where((device) => device.lastConnected != null)
        .toList();

    if (connectedDevices.isEmpty) return null;

    connectedDevices.sort((a, b) =>
        (b.lastConnected ?? DateTime.zero).compareTo(a.lastConnected ?? DateTime.zero));

    return connectedDevices.first;
  }

  @override
  Future<Result<void>> updateConnectionCount(String deviceId) async {
    try {
      final device = _cachedDevices.firstWhere((d) => d.id == deviceId);
      final updatedDevice = BLEDevice(
        id: device.id,
        name: device.name,
        rssi: device.rssi,
        isConnectable: device.isConnectable,
        isConnected: device.isConnected,
        isFavorite: device.isFavorite,
        lastConnected: DateTime.now(),
        connectionCount: (device.connectionCount ?? 0) + 1,
        serviceUuid: device.serviceUuid,
      );

      final index = _cachedDevices.indexWhere((d) => d.id == deviceId);
      if (index >= 0) {
        _cachedDevices[index] = updatedDevice;
      }

      return const Success(null);

    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  Stream<int> get signalStrength => _datasource.signalStrength;

  @override
  Future<Result<void>> resetConnection() async {
    try {
      await _datasource.resetConnection();
      _currentDevice = null;
      _reconnectAttempts = 0;
      _reconnectTimer?.cancel();
      return const Success(null);
    } catch (error) {
      return Failure(exceptionToFailure(error));
    }
  }

  @override
  ConnectionStats get connectionStats => _datasource.connectionStats;

  /// Set callbacks for BLE events
  void setCallbacks(BLECallbacks callbacks) {
    _callbacks = callbacks;
  }

  /// Clear callbacks
  void clearCallbacks() {
    _callbacks = null;
  }

  /// Schedule automatic reconnection
  void _scheduleReconnect(String deviceId) {
    if (_reconnectAttempts >= BLEConstants.MAX_RECONNECT_ATTEMPTS) {
      _logger.e('Max reconnect attempts reached for $deviceId');
      return;
    }

    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(BLEConstants.RECONNECT_DELAY, () async {
      _reconnectAttempts++;
      _logger.i('Attempting reconnect $_reconnectAttempts/$BLEConstants.MAX_RECONNECT_ATTEMPTS');

      final result = await connectToDevice(deviceId);
      if (result.isFailure()) {
        _scheduleReconnect(deviceId);
      }
    });
  }

  /// Cleanup resources
  Future<void> dispose() async {
    _logger.i('Disposing BLE repository');

    _scanTimeoutTimer?.cancel();
    _reconnectTimer?.cancel();

    await disconnectFromDevice();
    await _datasource.dispose();

    await _devicesController.close();
    await _scanResultsController.close();

    _callbacks = null;
    _logger.i('BLE repository disposed');
  }

  /// Add device to cache
  void _addToCache(BLEDevice device) {
    final existingIndex = _cachedDevices.indexWhere((d) => d.id == device.id);
    if (existingIndex >= 0) {
      _cachedDevices[existingIndex] = device;
    } else {
      _cachedDevices.add(device);
    }
  }

  /// Load cached devices from storage
  Future<void> _loadCachedDevices() async {
    // This would load from database in a real implementation
    _cachedDevices = [];
    _logger.d('Loaded ${_cachedDevices.length} cached devices');
  }

  /// Save device to cache storage
  Future<void> _saveDeviceToCache(BLEDevice device) async {
    // This would save to database in a real implementation
    _logger.d('Saved device to cache: ${device.name}');
  }
}
