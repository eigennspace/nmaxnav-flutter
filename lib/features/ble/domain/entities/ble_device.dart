import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nmaxnav_flutter/core/constants/ble_constants.dart';

part 'ble_device.freezed.dart';
part 'ble_device.g.dart';

@freezed
class BLEDevice with _$BLEDevice {
  const factory BLEDevice({
    required String id,
    required String name,
    required int rssi,
    @Default(false) bool isConnectable,
    @Default(false) bool isConnected,
    @Default(false) bool isFavorite,
    DateTime? lastConnected,
    int? connectionCount,
    String? serviceUuid,
  }) = _BLEDevice;

  factory BLEDevice.fromJson(Map<String, dynamic> json) =>
      _$BLEDeviceFromJson(json);

  const BLEDevice._();

  /// Get signal strength description
  String get signalStrength => BLEConstants.getSignalStrength(rssi);

  /// Get signal strength percentage (0-100)
  int get signalPercentage => BLEConstants.rssiToPercentage(rssi);

  /// Check if signal is acceptable for connection
  bool get hasAcceptableSignal => BLEConstants.isSignalAcceptable(rssi);

  /// Check if this is a supported device
  bool get isSupported => BLEConstants.isSupportedDevice(name);

  /// Get formatted display name
  String get displayName => name.isEmpty ? 'Unknown Device' : name;

  /// Get formatted device ID (shortened for display)
  String get shortId => id.length > 8 ? '${id.substring(0, 8)}...' : id;
}

@freezed
class BLEConnectionState with _$BLEConnectionState {
  const factory BLEConnectionState.disconnected() = _Disconnected;
  const factory BLEConnectionState.connecting() = _Connecting;
  const factory BLEConnectionState.connected({
    required String deviceId,
    @Default(0) int mtuSize,
  }) = _Connected;
  const factory BLEConnectionState.disconnecting() = _Disconnecting;
  const factory BLEConnectionState.error({
    required String message,
  }) = _Error;

  const BLEConnectionState._();

  bool get isConnected => this is _Connected;
  bool get isConnecting => this is _Connecting;
  bool get isDisconnected => this is _Disconnected;
  bool get hasError => this is _Error;
}

@freezed
class NavigationPacket with _$NavigationPacket {
  const factory NavigationPacket({
    required String command,
    required double distance, // in kilometers
    @Default('') String streetName,
    @Default(0) int turnAngle, // in degrees
  }) = _NavigationPacket;

  factory NavigationPacket.fromJson(Map<String, dynamic> json) =>
      _$NavigationPacketFromJson(json);

  const NavigationPacket._();

  /// Convert to BLE packet bytes
  List<int> toBytes() {
    final bytes = <int>[];

    // Header
    bytes.add(BLEConstants.PACKET_HEADER);

    // Packet type
    bytes.add(BLEConstants.PACKET_TYPE_NAVIGATION);

    // Command
    bytes.add(_commandToByte());

    // Distance (2 bytes, in meters)
    final distanceMeters = (distance * 1000).toInt();
    bytes.add((distanceMeters >> 8) & 0xFF);
    bytes.add(distanceMeters & 0xFF);

    // Turn angle (1 byte, signed)
    final signedAngle = turnAngle.clamp(-128, 127);
    bytes.add(signedAngle & 0xFF);

    // Padding to fixed size
    while (bytes.length < BLEConstants.NAVIGATION_PACKET_SIZE - 1) {
      bytes.add(0x00);
    }

    // Footer
    bytes.add(BLEConstants.PACKET_FOOTER);

    return bytes;
  }

  /// Parse command from instruction string
  static NavigationPacket fromInstruction(String instruction, double distance) {
    final normalizedInstruction = instruction.toLowerCase();
    String command;

    if (normalizedInstruction.contains('straight') || normalizedInstruction.contains('continue')) {
      command = 'STRAIGHT';
    } else if (normalizedInstruction.contains('left')) {
      if (normalizedInstruction.contains('slight')) {
        command = 'SLIGHT_LEFT';
      } else if (normalizedInstruction.contains('sharp')) {
        command = 'TURN_LEFT';
      } else {
        command = 'TURN_LEFT';
      }
    } else if (normalizedInstruction.contains('right')) {
      if (normalizedInstruction.contains('slight')) {
        command = 'SLIGHT_RIGHT';
      } else if (normalizedInstruction.contains('sharp')) {
        command = 'TURN_RIGHT';
      } else {
        command = 'TURN_RIGHT';
      }
    } else if (normalizedInstruction.contains('u-turn')) {
      command = 'U_TURN';
    } else if (normalizedInstruction.contains('roundabout')) {
      command = 'ROUNDABOUT';
    } else if (normalizedInstruction.contains('arrive') || normalizedInstruction.contains('reached')) {
      command = 'DESTINATION_REACHED';
    } else {
      command = 'STRAIGHT'; // Default
    }

    return NavigationPacket(
      command: command,
      distance: distance,
    );
  }

  int _commandToByte() {
    switch (command.toUpperCase()) {
      case 'STRAIGHT':
        return BLEConstants.CMD_STRAIGHT;
      case 'TURN_LEFT':
        return BLEConstants.CMD_TURN_LEFT;
      case 'TURN_RIGHT':
        return BLEConstants.CMD_TURN_RIGHT;
      case 'SLIGHT_LEFT':
        return BLEConstants.CMD_SLIGHT_LEFT;
      case 'SLIGHT_RIGHT':
        return BLEConstants.CMD_SLIGHT_RIGHT;
      case 'U_TURN':
        return BLEConstants.CMD_U_TURN;
      case 'ROUNDABOUT':
        return BLEConstants.CMD_ROUNDABOUT;
      case 'DESTINATION_REACHED':
        return BLEConstants.CMD_DESTINATION_REACHED;
      default:
        return BLEConstants.CMD_STRAIGHT;
    }
  }
}

@freezed
class BLETransmissionResult with _$BLETransmissionResult {
  const factory BLETransmissionResult.success({
    @Default(0) int bytesSent,
    @Default(0) int packetsSent,
  }) = _Success;

  const factory BLETransmissionResult.failure({
    required String error,
    @Default(0) int bytesSent,
    @Default(0) int packetsSent,
  }) = _Failure;

  const factory BLETransmissionResult.timeout({
    @Default(0) int bytesSent,
    @Default(0) int packetsSent,
  }) = _Timeout;

  const BLETransmissionResult._();

  bool get isSuccess => this is _Success;
  bool get isFailure => this is _Failure || this is _Timeout;
}
