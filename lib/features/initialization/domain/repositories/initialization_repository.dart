import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/initialization/domain/entities/initialization_state.dart';

/// Repository for app initialization operations.
abstract class InitializationRepository {
  /// Check if app is initialized for first time
  Future<Result<bool>> isFirstTimeSetup();

  /// Complete first time setup
  Future<Result<void>> completeFirstTimeSetup();

  /// Check if all required permissions are granted
  Future<Result<bool>> checkPermissions();

  /// Request required permissions
  Future<Result<bool>> requestPermissions();

  /// Initialize app services
  Future<Result<void>> initializeServices();

  /// Load database
  Future<Result<void>> loadDatabase();

  /// Check location service status
  Future<Result<bool>> checkLocationService();

  /// Check Bluetooth service status
  Future<Result<bool>> checkBluetoothService();

  /// Get initialization progress
  Stream<InitializationState> get initializationProgress;

  /// Reset initialization (for testing)
  Future<Result<void>> resetInitialization();

  /// Get saved initialization state
  Future<InitializationState?> getSavedState();

  /// Save initialization state
  Future<Result<void>> saveState(InitializationState state);
}
