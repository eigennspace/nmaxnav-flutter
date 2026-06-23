import 'dart:async';
import 'package:flutter_reactive_ble/flutter_reactive_ble.dart';
import 'package:nmaxnav_flutter/core/constants/ble_constants.dart';
import 'package:nmaxnav_flutter/core/error/failures.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart' as app_logger;
import 'package:nmaxnav_flutter/features/ble/domain/entities/ble_device.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../domain/repositories/ble_repository.dart';

/// BLE datasource that handles direct communication with the BLE hardware.
/// This is a low-level interface that wraps the flutter_reactive_ble package.
class BLEDatasource {
  final FlutterReactiveBle _ble;
  final app_logger.AppLoggerClass _logger;

  String? _currentDeviceId;
  StreamSubscription<ConnectionStateUpdate>? _connectionSubscription;
  StreamSubscription<List<int>>? _notifySubscription;
  StreamSubscription<DiscoveredDevice>? _scanSubscription;

  final _connectionStateController = StreamController<BLEConnectionState>.broadcast();
  final _incomingDataController = StreamController<List<int>>.broadcast();
  final _signalStrengthController = StreamController<int>.broadcast();

  Timer? _heartbeatTimer;
  int _currentMtuSize = 20; // Default BLE MTU
  final _connectionStats = ConnectionStatsTracker();

  BLEDatasource({
    required FlutterReactiveBle ble,
    required app_logger.AppLoggerClass logger,
  })  : _ble = ble,
        _logger = logger;

  /// Stream of connection state changes
  Stream<BLEConnectionState> get connectionState => _connectionStateController.stream;

  /// Stream of incoming data
  Stream<List<int>> get incomingData => _incomingDataController.stream;

  /// Stream of signal strength changes
  Stream<int> get signalStrength => _signalStrengthController.stream;

  /// Current connection state
  BLEConnectionState _currentState = const BLEConnectionState.disconnected();

  BLEConnectionState get currentState => _currentState;

  /// Current connected device ID
  String? get currentDeviceId => _currentDeviceId;

  /// Check if connected
  bool get isConnected => _currentState.isConnected && _currentDeviceId != null;

  /// Current MTU size
  int get currentMtuSize => _currentMtuSize;

  /// Connection stats
  ConnectionStats get connectionStats => _connectionStats.toStats();

  /// Scan for devices
  Stream<List<BLEDevice>> scanForDevices({Duration? timeout}) {
    _logger.i('Starting BLE scan...');

    final scanTimeout = timeout ?? BLEConstants.SCAN_TIMEOUT;

    return _ble.scanForDevices(
      withServices: [BLEConstants.NMAX_SERVICE_UUID],
      scanMode: ScanMode.balanced,
    ).timeout(scanTimeout, onTimeout: () {
      _logger.w('BLE scan timed out');
      return const Stream.empty();
    }).map(
      (device) => BLEDevice(
        id: device.id,
        name: device.name.isEmpty ? 'Unknown Device' : device.name,
        rssi: device.rssi,
        isConnectable: true,
      ),
    ).handleError((error) {
      _logger.e('BLE scan error: $error');
      return [];
    });
  }

  /// Connect to a device
  Future<void> connectToDevice(String deviceId) async {
    try {
      _logger.i('Connecting to device: $deviceId');

      // Update state
      _currentState = const BLEConnectionState.connecting();
      _connectionStateController.add(_currentState);

      // Set up connection state listener
      _connectionSubscription = _ble.connectToDevice(
        deviceId: deviceId,
        servicesToDiscover: [BLEConstants.NMAX_SERVICE_UUID],
        connectionTimeout: BLEConstants.CONNECTION_TIMEOUT,
      ).listen(
        (state) => _handleConnectionState(state),
        onError: (error) {
          _logger.e('Connection error: $error');
          _currentState = BLEConnectionState.error(message: error.toString());
          _connectionStateController.add(_currentState);
          _connectionStats.recordFailure();
        },
      );

      _currentDeviceId = deviceId;

    } catch (error) {
      _logger.e('Connection failed: $error');
      _currentState = BLEConnectionState.error(message: error.toString());
      _connectionStateController.add(_currentState);
      _connectionStats.recordFailure();
      rethrow;
    }
  }

  /// Disconnect from current device
  Future<void> disconnectFromDevice() async {
    try {
      _logger.i('Disconnecting from device');

      _currentState = const BLEConnectionState.disconnecting();
      _connectionStateController.add(_currentState);

      await _heartbeatTimer?.cancel();
      await _connectionSubscription?.cancel();
      await _notifySubscription?.cancel();

      if (_currentDeviceId != null) {
        await _ble.disconnectDevice(deviceId: _currentDeviceId!);
        _logger.i('Disconnected from $_currentDeviceId');
      }

      _currentDeviceId = null;
      _currentState = const BLEConnectionState.disconnected();
      _connectionStateController.add(_currentState);

    } catch (error) {
      _logger.e('Disconnect failed: $error');
      _currentState = const BLEConnectionState.disconnected();
      _connectionStateController.add(_currentState);
    }
  }

  /// Write data to connected device
  Future<void> writeData(List<int> data) async {
    if (_currentDeviceId == null) {
      throw const BLEFailure('No device connected');
    }

    try {
      await _ble.writeValueCharacteristic(
        QualifiedCharacteristic(
          deviceId: _currentDeviceId!,
          serviceId: BLEConstants.NMAX_SERVICE_UUID,
          characteristicId: BLEConstants.CHARACTERISTIC_WRITE,
        ),
        value: data,
        writeWithoutResponse: true,
      );

      _connectionStats.recordPacketSent();
      _logger.d('Sent ${data.length} bytes to $_currentDeviceId');

    } catch (error) {
      _logger.e('Write failed: $error');
      throw BLETransferFailure('Write failed: ${error.toString()}');
    }
  }

  /// Request MTU size
  Future<int> requestMtuSize(int mtuSize) async {
    if (_currentDeviceId == null) {
      throw const BLEFailure('No device connected');
    }

    try {
      final requestedMtu = mtuSize.clamp(23, BLEConstants.MTU_SIZE);
      final negotiatedMtu = await _ble.requestMtu(
        deviceId: _currentDeviceId!,
        mtuSize: requestedMtu,
      );

      _currentMtuSize = negotiatedMtu;
      _logger.i('MTU negotiated: $negotiatedMtu (requested: $requestedMtu)');

      return negotiatedMtu;

    } catch (error) {
      _logger.e('MTU request failed: $error');
      throw BLEFailure('MTU request failed: ${error.toString()}');
    }
  }

  /// Check permissions
  Future<bool> checkPermissions() async {
    final statuses = await [
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.location,
    ].request();

    return statuses.values.every((status) => status.isGranted);
  }

  /// Request permissions
  Future<bool> requestPermissions() async {
    _logger.i('Requesting BLE permissions...');

    final statuses = await [
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.locationWhenInUse,
    ].request();

    final allGranted = statuses.values.every((status) => status.isGranted);

    if (!allGranted) {
      _logger.w('Some permissions were not granted: $statuses');
    } else {
      _logger.i('All permissions granted');
    }

    return allGranted;
  }

  /// Start heartbeat to maintain connection
  Future<void> startHeartbeat() async {
    await _heartbeatTimer?.cancel();

    _heartbeatTimer = Timer.periodic(
      BLEConstants.HEARTBEAT_INTERVAL,
      (_) => _sendHeartbeat(),
    );

    _logger.i('Heartbeat started');
  }

  /// Stop heartbeat
  Future<void> stopHeartbeat() async {
    await _heartbeatTimer?.cancel();
    _logger.i('Heartbeat stopped');
  }

  /// Reset connection state
  Future<void> resetConnection() async {
    await disconnectFromDevice();
    _connectionStats.reset();
    _currentState = const BLEConnectionState.disconnected();
    _connectionStateController.add(_currentState);
  }

  /// Handle connection state changes
  void _handleConnectionState(ConnectionStateUpdate state) {
    _logger.i('Connection state: ${state.connectionState} for ${state.deviceId}');

    switch (state.connectionState) {
      case DeviceConnectionState.connecting:
        _currentState = const BLEConnectionState.connecting();
        break;

      case DeviceConnectionState.connected:
        _currentState = BLEConnectionState.connected(deviceId: state.deviceId);
        _connectionStats.recordSuccess();
        _setupNotifySubscription(state.deviceId);
        _startAutoReconnect(state.deviceId);
        break;

      case DeviceConnectionState.disconnecting:
        _currentState = const BLEConnectionState.disconnecting();
        break;

      case DeviceConnectionState.disconnected:
        _currentState = const BLEConnectionState.disconnected();
        _connectionStats.recordDisconnection();
        _handleDisconnection(state);
        break;
    }

    _connectionStateController.add(_currentState);
  }

  /// Set up notify subscription for incoming data
  void _setupNotifySubscription(String deviceId) {
    _notifySubscription?.cancel();
    _notifySubscription = _ble.subscribeToCharacteristic(
      QualifiedCharacteristic(
        deviceId: deviceId,
        serviceId: BLEConstants.NMAX_SERVICE_UUID,
        characteristicId: BLEConstants.CHARACTERISTIC_NOTIFY,
      ),
    ).listen(
      (data) => _handleIncomingData(data),
      onError: (error) {
        _logger.e('Notify error: $error');
      },
    );

    _logger.i('Notify subscription set up for $deviceId');
  }

  /// Handle incoming data
  void _handleIncomingData(List<int> data) {
    _logger.d('Received ${data.length} bytes: $data');
    _incomingDataController.add(data);
    _connectionStats.recordPacketReceived();
  }

  /// Handle disconnection
  void _handleDisconnection(ConnectionStateUpdate state) {
    _logger.i('Device disconnected: ${state.deviceId}');

    if (_currentDeviceId == state.deviceId) {
      _currentDeviceId = null;
    }

    // Cancel subscriptions
    _notifySubscription?.cancel();
    _heartbeatTimer?.cancel();
  }

  /// Start auto-reconnect mechanism
  void _startAutoReconnect(String deviceId) {
    // Auto-reconnect logic would be handled at higher level
    _logger.d('Auto-reconnect monitoring for $deviceId');
  }

  /// Send heartbeat packet
  Future<void> _sendHeartbeat() async {
    if (!isConnected) return;

    try {
      final heartbeatPacket = _createHeartbeatPacket();
      await writeData(heartbeatPacket);
      _logger.d('Heartbeat sent');
    } catch (error) {
      _logger.e('Heartbeat failed: $error');
    }
  }

  /// Create heartbeat packet
  List<int> _createHeartbeatPacket() {
    return [
      BLEConstants.PACKET_HEADER,
      BLEConstants.PACKET_TYPE_HEARTBEAT,
      0x00, // Status byte
      0x00, // Padding
      BLEConstants.PACKET_FOOTER,
    ];
  }

  /// Cleanup resources
  Future<void> dispose() async {
    await disconnectFromDevice();
    await _connectionStateController.close();
    await _incomingDataController.close();
    await _signalStrengthController.close();
    await _scanSubscription?.cancel();
  }
}

/// Connection stats tracker
class ConnectionStatsTracker {
  int _totalConnections = 0;
  int _successfulConnections = 0;
  int _failedConnections = 0;
  int _totalReconnections = 0;
  int _totalPacketsSent = 0;
  int _totalPacketsReceived = 0;
  DateTime? _connectionStartTime;
  DateTime? _lastConnectionTime;
  DateTime? _lastDisconnectionTime;
  int _currentMtuSize = 20;

  void recordSuccess() {
    _totalConnections++;
    _successfulConnections++;
    _connectionStartTime = DateTime.now();
    _lastConnectionTime = DateTime.now();
  }

  void recordFailure() {
    _totalConnections++;
    _failedConnections++;
    _connectionStartTime = null;
  }

  void recordReconnection() {
    _totalReconnections++;
  }

  void recordDisconnection() {
    _lastDisconnectionTime = DateTime.now();
  }

  void recordPacketSent() {
    _totalPacketsSent++;
  }

  void recordPacketReceived() {
    _totalPacketsReceived++;
  }

  void setMtuSize(int mtu) {
    _currentMtuSize = mtu;
  }

  void reset() {
    _totalConnections = 0;
    _successfulConnections = 0;
    _failedConnections = 0;
    _totalReconnections = 0;
    _totalPacketsSent = 0;
    _totalPacketsReceived = 0;
    _connectionStartTime = null;
    _lastConnectionTime = null;
    _lastDisconnectionTime = null;
    _currentMtuSize = 20;
  }

  ConnectionStats toStats() {
    final now = DateTime.now();
    final connectionTime = _connectionStartTime != null
        ? now.difference(_connectionStartTime!)
        : Duration.zero;

    return ConnectionStats(
      totalConnections: _totalConnections,
      successfulConnections: _successfulConnections,
      failedConnections: _failedConnections,
      totalReconnections: _totalReconnections,
      totalPacketsSent: _totalPacketsSent,
      totalPacketsReceived: _totalPacketsReceived,
      averageConnectionTime: connectionTime,
      lastConnectionTime: _lastConnectionTime,
      lastDisconnectionTime: _lastDisconnectionTime,
      currentMtuSize: _currentMtuSize,
    );
  }
}
