import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/ble/domain/entities/ble_device.dart';

/// Abstract repository for BLE operations.
/// All BLE communication should go through this interface.
abstract class BLERepository {
  /// Stream of discovered devices during scanning
  Stream<List<BLEDevice>> scanForDevices({Duration? timeout});

  /// Connect to a specific device by ID
  Future<Result<void>> connectToDevice(String deviceId);

  /// Disconnect from the current device
  Future<Result<void>> disconnectFromDevice();

  /// Stream of connection state changes
  Stream<BLEConnectionState> get connectionState;

  /// Send navigation data to connected device
  Future<Result<BLETransmissionResult>> sendNavigationData(NavigationPacket packet);

  /// Stream of incoming data from the connected device
  Stream<List<int>> get incomingData;

  /// Start heartbeat to maintain connection
  Future<Result<void>> startHeartbeat();

  /// Stop heartbeat
  Future<Result<void>> stopHeartbeat();

  /// Get the currently connected device
  BLEDevice? get currentDevice;

  /// Check if connected to a device
  bool get isConnected;

  /// Get connection state synchronously
  BLEConnectionState get currentState;

  /// Request MTU size negotiation
  Future<Result<int>> requestMtuSize(int mtuSize);

  /// Check if permissions are granted
  Future<bool> checkPermissions();

  /// Request required permissions
  Future<Result<bool>> requestPermissions();

  /// Get available devices from cache
  Future<List<BLEDevice>> getCachedDevices();

  /// Clear device cache
  Future<Result<void>> clearCache();

  /// Set a device as favorite
  Future<Result<void>> setFavoriteDevice(String deviceId, bool isFavorite);

  /// Get favorite devices
  Future<List<BLEDevice>> getFavoriteDevices();

  /// Get last connected device
  Future<BLEDevice?> getLastConnectedDevice();

  /// Update device connection count
  Future<Result<void>> updateConnectionCount(String deviceId);

  /// Get signal strength history for a device
  Stream<int> get signalStrength;

  /// Reset connection state
  Future<Result<void>> resetConnection();

  /// Get connection statistics
  ConnectionStats get connectionStats;
}

/// Connection statistics for monitoring and analytics
class ConnectionStats {
  final int totalConnections;
  final int successfulConnections;
  final int failedConnections;
  final int totalReconnections;
  final int totalPacketsSent;
  final int totalPacketsReceived;
  final Duration averageConnectionTime;
  final DateTime? lastConnectionTime;
  final DateTime? lastDisconnectionTime;
  final int currentMtuSize;

  const ConnectionStats({
    required this.totalConnections,
    required this.successfulConnections,
    required this.failedConnections,
    required this.totalReconnections,
    required this.totalPacketsSent,
    required this.totalPacketsReceived,
    required this.averageConnectionTime,
    this.lastConnectionTime,
    this.lastDisconnectionTime,
    required this.currentMtuSize,
  });

  double get successRate {
    if (totalConnections == 0) return 0.0;
    return successfulConnections / totalConnections;
  }

  double get failureRate {
    if (totalConnections == 0) return 0.0;
    return failedConnections / totalConnections;
  }

  int get totalAttempts => totalConnections + totalReconnections;

  @override
  String toString() {
    return 'ConnectionStats('
        'total: $totalConnections, '
        'success: $successfulConnections, '
        'failed: $failedConnections, '
        'reconnects: $totalReconnections, '
        'packets_sent: $totalPacketsSent, '
        'packets_received: $totalPacketsReceived, '
        'success_rate: ${(successRate * 100).toStringAsFixed(1)}%, '
        'mtu: $currentMtuSize'
        ')';
  }
}

/// BLE operation callbacks for monitoring and events
abstract class BLECallbacks {
  void onDeviceDiscovered(BLEDevice device);
  void onDeviceConnected(String deviceId);
  void onDeviceDisconnected(String deviceId);
  void onConnectionError(String deviceId, String error);
  void onDataReceived(List<int> data);
  void onDataSent(int bytesSent);
  void onSignalStrengthChanged(int rssi);
  void onMtuChanged(int mtuSize);
}

/// Default no-op implementation of callbacks
class NoOpBLECallbacks implements BLECallbacks {
  @override
  void onDataReceived(List<int> data) {}

  @override
  void onDataSent(int bytesSent) {}

  @override
  void onConnectionError(String deviceId, String error) {}

  @override
  void onDeviceConnected(String deviceId) {}

  @override
  void onDeviceDisconnected(String deviceId) {}

  @override
  void onDeviceDiscovered(BLEDevice device) {}

  @override
  void onMtuChanged(int mtuSize) {}

  @override
  void onSignalStrengthChanged(int rssi) {}
}
