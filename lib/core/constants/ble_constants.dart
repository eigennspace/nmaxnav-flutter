import 'package:flutter_reactive_ble/flutter_reactive_ble.dart';

class BLEConstants {
  // NMAX Dashboard Service UUIDs (Yamaha NMAX specific UUIDs)
  static final Uuid NMAX_SERVICE_UUID = Uuid.parse('0000FFF0-0000-1000-8000-00805F9B34FB');
  static final Uuid CHARACTERISTIC_WRITE = Uuid.parse('0000FFF1-0000-1000-8000-00805F9B34FB');
  static final Uuid CHARACTERISTIC_NOTIFY = Uuid.parse('0000FFF2-0000-1000-8000-00805F9B34FB');

  // Packet Protocol
  static const int PACKET_HEADER = 0xAA;
  static const int PACKET_FOOTER = 0x55;

  // Packet Types
  static const int PACKET_TYPE_NAVIGATION = 0x01;
  static const int PACKET_TYPE_HEARTBEAT = 0x02;
  static const int PACKET_TYPE_ACK = 0x03;
  static const int PACKET_TYPE_NACK = 0x04;
  static const int PACKET_TYPE_STATUS = 0x05;
  static const int PACKET_TYPE_COMMAND = 0x06;

  // Navigation Commands
  static const int CMD_STRAIGHT = 0x00;
  static const int CMD_TURN_LEFT = 0x01;
  static const int CMD_TURN_RIGHT = 0x02;
  static const int CMD_U_TURN = 0x03;
  static const int CMD_ROUNDABOUT = 0x04;
  static const int CMD_DESTINATION_REACHED = 0x05;
  static const int CMD_DESTINATION_LEFT = 0x0A;
  static const int CMD_SLIGHT_LEFT = 0x0B;
  static const int CMD_SLIGHT_RIGHT = 0x0C;
  static const int CMD_KEEP_LEFT = 0x0D;
  static const int CMD_KEEP_RIGHT = 0x0E;

  // Status Commands
  static const int STATUS_READY = 0x01;
  static const int STATUS_BUSY = 0x02;
  static const int STATUS_ERROR = 0x03;

  // Connection Parameters
  static const Duration SCAN_TIMEOUT = Duration(seconds: 30);
  static const Duration CONNECTION_TIMEOUT = Duration(seconds: 15);
  static const int MTU_SIZE = 512;
  static const Duration RECONNECT_DELAY = Duration(seconds: 5);
  static const int MAX_RECONNECT_ATTEMPTS = 3;
  static const Duration HEARTBEAT_INTERVAL = Duration(seconds: 30);

  // Signal strength thresholds (RSSI)
  static const int RSSI_EXCELLENT = -50;
  static const int RSSI_GOOD = -70;
  static const int RSSI_FAIR = -85;
  static const int RSSI_POOR = -100;

  // Device filters
  static const List<String> SUPPORTED_DEVICES = [
    'NMAX',
    'YAMAHA',
    'Dashboard',
  ];

  // Data packet size limits
  static const int MAX_PACKET_SIZE = 512;
  static const int NAVIGATION_PACKET_SIZE = 16; // Fixed size for navigation packets

  // Error codes
  static const int ERROR_NONE = 0x00;
  static const int ERROR_INVALID_PACKET = 0x01;
  static const int ERROR_CHECKSUM_FAILED = 0x02;
  static const int ERROR_UNKNOWN_COMMAND = 0x03;
  static const int ERROR_BUFFER_OVERFLOW = 0x04;
  static const int ERROR_CONNECTION_LOST = 0x05;

  /// Get signal strength description from RSSI value
  static String getSignalStrength(int rssi) {
    if (rssi >= RSSI_EXCELLENT) return 'excellent';
    if (rssi >= RSSI_GOOD) return 'good';
    if (rssi >= RSSI_FAIR) return 'fair';
    if (rssi >= RSSI_POOR) return 'poor';
    return 'very_poor';
  }

  /// Check if RSSI value is acceptable for connection
  static bool isSignalAcceptable(int rssi) {
    return rssi >= RSSI_POOR;
  }

  /// Check if device name matches supported devices
  static bool isSupportedDevice(String deviceName) {
    final upperName = deviceName.toUpperCase();
    return SUPPORTED_DEVICES.any((name) => upperName.contains(name));
  }

  /// Convert RSSI to percentage (0-100)
  static int rssiToPercentage(int rssi) {
    if (rssi >= RSSI_EXCELLENT) return 100;
    if (rssi <= RSSI_POOR) return 0;

    // Linear interpolation between -50 (100%) and -100 (0%)
    final percentage = ((rssi - RSSI_POOR) / (RSSI_EXCELLENT - RSSI_POOR) * 100).round();
    return percentage.clamp(0, 100);
  }
}
