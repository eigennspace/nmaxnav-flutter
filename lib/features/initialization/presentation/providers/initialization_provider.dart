import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/initialization/data/repositories/initialization_repository_impl.dart';
import 'package:nmaxnav_flutter/features/initialization/domain/entities/initialization_state.dart';
import 'package:nmaxnav_flutter/features/initialization/domain/repositories/initialization_repository.dart';

/// Mock implementation of InitializationRepository for quick startup
class MockInitializationRepository implements InitializationRepository {
  final AppLoggerClass _logger = AppLoggerClass();

  @override
  Stream<InitializationState> get initializationProgress => StreamController<InitializationState>.broadcast().stream;

  @override
  Future<Result<bool>> isFirstTimeSetup() async => Result.success(false);

  @override
  Future<Result<void>> completeFirstTimeSetup() async => Result.success(null);

  @override
  Future<Result<bool>> checkPermissions() async => Result.success(true);

  @override
  Future<Result<bool>> requestPermissions() async => Result.success(true);

  @override
  Future<Result<void>> initializeServices() async => Result.success(null);

  @override
  Future<Result<void>> loadDatabase() async => Result.success(null);

  @override
  Future<Result<bool>> checkLocationService() async => Result.success(true);

  @override
  Future<Result<bool>> checkBluetoothService() async => Result.success(true);

  @override
  Future<Result<void>> resetInitialization() async => Result.success(null);

  @override
  Future<InitializationState?> getSavedState() async => const InitializationState.complete();

  @override
  Future<Result<void>> saveState(InitializationState state) async => Result.success(null);

  void dispose() {}
}

/// Provider for initialization repository
final initializationRepositoryProvider = Provider<InitializationRepository>((ref) {
  return MockInitializationRepository();
});

/// Provider for initialization state
final initializationProvider = StateNotifierProvider<InitializationNotifier, InitializationState>((ref) {
  final repository = ref.watch(initializationRepositoryProvider);
  return InitializationNotifier(repository);
});

/// Notifier for managing initialization state
class InitializationNotifier extends StateNotifier<InitializationState> {
  final InitializationRepository _repository;
  final AppLoggerClass _logger = AppLoggerClass();

  InitializationNotifier(this._repository) : super(const InitializationState.initial());

  /// Start initialization process
  Future<void> initialize() async {
    try {
      _logger.i('Starting app initialization...');

      // Check if first time setup
      final isFirstTimeResult = await _repository.isFirstTimeSetup();

      if (isFirstTimeResult.isFailure() || isFirstTimeResult.dataOrNull == true) {
        // First time setup needed
        await _performFirstTimeSetup();
      } else {
        // Regular initialization
        await _performRegularInit();
      }

    } catch (error) {
      _logger.e('Initialization failed: $error');
      state = InitializationState.error(
        message: error.toString(),
        isCritical: true,
        errorType: 'initialization_error',
      );
    }
  }

  /// Perform first time setup
  Future<void> _performFirstTimeSetup() async {
    try {
      _logger.i('Performing first time setup...');

      // Check permissions
      state = const InitializationState.checkingPermissions();
      final permissionsResult = await _repository.checkPermissions();

      if (!permissionsResult.isSuccess() || permissionsResult.dataOrNull != true) {
        // Request permissions
        state = const InitializationState.requestingPermissions();
        final requestResult = await _repository.requestPermissions();

        if (!requestResult.isSuccess() || requestResult.dataOrNull != true) {
          state = InitializationState.error(
            message: 'Permissions required for navigation features',
            isCritical: true,
            errorType: 'permission_denied',
          );
          return;
        }
      }

      // Initialize services
      state = const InitializationState.initializingServices(
        progress: 0,
        currentStep: 'Initializing services',
      );

      await _repository.initializeServices();

      // Load database
      state = const InitializationState.loadingDatabase();
      await _repository.loadDatabase();

      // Complete first time setup
      await _repository.completeFirstTimeSetup();

      state = const InitializationState.complete();
      _logger.i('First time setup completed successfully');

    } catch (error) {
      _logger.e('First time setup failed: $error');
      state = InitializationState.error(
        message: 'Setup failed: ${error.toString()}',
        isCritical: true,
        errorType: 'setup_error',
      );
    }
  }

  /// Perform regular initialization
  Future<void> _performRegularInit() async {
    try {
      _logger.i('Performing regular initialization...');

      // Quick permission check
      final permissionsResult = await _repository.checkPermissions();

      if (!permissionsResult.isSuccess() || permissionsResult.dataOrNull != true) {
        state = InitializationState.error(
          message: 'Missing required permissions',
          isCritical: false,
          errorType: 'permission_missing',
        );
        return;
      }

      // Initialize services
      state = const InitializationState.initializingServices(
        progress: 0,
        currentStep: 'Loading services',
      );

      await _repository.initializeServices();

      // Complete initialization
      state = const InitializationState.complete();
      _logger.i('Initialization completed successfully');

    } catch (error) {
      _logger.e('Regular initialization failed: $error');
      state = InitializationState.error(
        message: 'Initialization failed: ${error.toString()}',
        isCritical: false,
        errorType: 'init_error',
      );
    }
  }

  /// Retry initialization
  Future<void> retry() async {
    _logger.i('Retrying initialization...');
    state = const InitializationState.initial();
    await initialize();
  }

  /// Skip initialization (for testing)
  void skip() {
    _logger.i('Skipping initialization');
    state = const InitializationState.complete();
  }

  /// Reset initialization state
  Future<void> reset() async {
    _logger.i('Resetting initialization');
    final result = await _repository.resetInitialization();

    if (result.isSuccess()) {
      state = const InitializationState.initial();
    } else {
      state = InitializationState.error(
        message: 'Reset failed: ${result.failureOrNull?.message ?? "Unknown error"}',
        isCritical: false,
        errorType: 'reset_error',
      );
    }
  }

  @override
  void dispose() {
    _logger.i('InitializationNotifier disposed');
    super.dispose();
  }
}
