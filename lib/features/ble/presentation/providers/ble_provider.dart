import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/ble/domain/repositories/ble_repository.dart';
import 'package:nmaxnav_flutter/core/error/failures.dart';

/// Provider for BLERepository
final bleRepositoryProvider = Provider<BLERepository>((ref) {
  return BLERepositoryImpl();
});

/// Simple implementation of BLERepository for testing
class BLERepositoryImpl implements BLERepository {
  final AppLoggerClass _logger = AppLoggerClass();

  @override
  bool get isConnected => false;

  @override
  Future<Result<bool>> requestPermissions() async {
    try {
      // For now, return success since we don't have actual BLE implementation
      return Result.success(true);
    } catch (e) {
      _logger.e('Error requesting BLE permissions: $e');
      return Result.failure(BluetoothPermissionFailure('Failed to request BLE permissions'));
    }
  }

  @override
  Future<void> connect(String deviceId) async {
    _logger.i('Connecting to BLE device: $deviceId');
    // Implementation pending
  }

  @override
  Future<void> disconnect() async {
    _logger.i('Disconnecting BLE device');
    // Implementation pending
  }

  @override
  Stream<bool> get connectionState {
    // Return a stream that always emits false for now
    return Stream.value(false);
  }

  @override
  Future<void> sendNavigationData(String data) async {
    _logger.d('Sending navigation data: $data');
    // Implementation pending
  }
}
