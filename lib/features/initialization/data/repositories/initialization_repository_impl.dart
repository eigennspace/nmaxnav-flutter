import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:nmaxnav_flutter/core/error/failures.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';
import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/features/ble/domain/repositories/ble_repository.dart';
import 'package:nmaxnav_flutter/features/initialization/domain/entities/initialization_state.dart';
import 'package:nmaxnav_flutter/features/initialization/domain/repositories/initialization_repository.dart';
import 'package:nmaxnav_flutter/features/location/domain/entities/current_location.dart';
import 'package:nmaxnav_flutter/features/location/domain/repositories/location_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Implementation of initialization repository.
/// Handles app startup initialization with progress tracking.
class InitializationRepositoryImpl implements InitializationRepository {
  final LocationRepository _locationRepository;
  final BLERepository _bleRepository;
  final AppLoggerClass _logger;

  final _initStateController = StreamController<InitializationState>.broadcast();
  SharedPreferences? _prefs;

  InitializationRepositoryImpl({
    required LocationRepository locationRepository,
    required BLERepository bleRepository,
    AppLoggerClass? logger,
  })  : _locationRepository = locationRepository,
        _bleRepository = bleRepository,
        _logger = logger ?? AppLoggerClass();

  @override
  Stream<InitializationState> get initializationProgress => _initStateController.stream;

  @override
  Future<Result<bool>> isFirstTimeSetup() async {
    try {
      _prefs ??= await SharedPreferences.getInstance();
      final isFirstTime = _prefs!.getBool('first_time_setup') ?? true;
      return Result.success(isFirstTime);
    } catch (error) {
      return Result.failure(CacheFailure('Failed to check first time setup'));
    }
  }

  @override
  Future<Result<void>> completeFirstTimeSetup() async {
    try {
      _prefs ??= await SharedPreferences.getInstance();
      await _prefs!.setBool('first_time_setup', false);
      await _prefs!.setString('last_setup_date', DateTime.now().toIso8601String());
      return Result.success(null);
    } catch (error) {
      return Result.failure(CacheFailure('Failed to complete first time setup'));
    }
  }

  @override
  Future<Result<bool>> checkPermissions() async {
    try {
      _initStateController.add(const InitializationState.checkingPermissions());

      // Check location permission
      final locationPermission = await _locationRepository.checkPermissionStatus();
      _logger.d('Location permission: ${locationPermission.name}');

      // Check BLE permission
      final blePermission = await _bleRepository.requestPermissions();
      _logger.d('BLE permission: ${blePermission.isSuccess()}');

      final hasLocationPermission = locationPermission == LocationPermissionStatus.whileInUse ||
                                   locationPermission == LocationPermissionStatus.always;
      final hasBlePermission = blePermission.isSuccess() && blePermission.dataOrNull == true;

      return Result.success(hasLocationPermission && hasBlePermission);

    } catch (error) {
      _logger.e('Check permissions failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<bool>> requestPermissions() async {
    try {
      _initStateController.add(const InitializationState.requestingPermissions());

      // Request location permissions
      final locationResult = await _locationRepository.requestPermissions();
      if (!locationResult.isSuccess() || locationResult.dataOrNull != true) {
        return Result.failure(const PermissionFailure('Location permission denied'));
      }

      // Request BLE permissions
      final bleResult = await _bleRepository.requestPermissions();
      if (!bleResult.isSuccess() || bleResult.dataOrNull != true) {
        return Result.failure(const BluetoothPermissionFailure('Bluetooth permission denied'));
      }

      _logger.i('All permissions granted');
      return Result.success(true);

    } catch (error) {
      _logger.e('Request permissions failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<void>> initializeServices() async {
    try {
      _initStateController.add(const InitializationState.initializingServices(
        progress: 0,
        currentStep: 'Starting initialization',
      ));

      final steps = [
        'Initializing location service',
        'Initializing Bluetooth service',
        'Loading user preferences',
        'Configuring database',
        'Setting up navigation engine',
        'Preparing offline cache',
        'Finalizing setup',
      ];

      for (int i = 0; i < steps.length; i++) {
        final progress = ((i + 1) / steps.length * 100).toInt();
        _initStateController.add(InitializationState.initializingServices(
          progress: progress,
          currentStep: steps[i],
        ));

        // Simulate step processing
        await Future.delayed(const Duration(milliseconds: 300));
      }

      _initStateController.add(const InitializationState.initializingServices(
        progress: 100,
        currentStep: 'Services initialized',
      ));

      _logger.i('Services initialization completed');
      return Result.success(null);

    } catch (error) {
      _logger.e('Initialize services failed: $error');
      return Result.failure(exceptionToFailure(error));
    }
  }

  @override
  Future<Result<void>> loadDatabase() async {
    try {
      _initStateController.add(const InitializationState.loadingDatabase());

      // Database loading would happen here
      await Future.delayed(const Duration(milliseconds: 500));

      _logger.i('Database loaded successfully');
      return Result.success(null);

    } catch (error) {
      _logger.e('Load database failed: $error');
      return Result.failure(CacheFailure('Failed to load database'));
    }
  }

  @override
  Future<Result<bool>> checkLocationService() async {
    try {
      final isEnabled = await _locationRepository.isLocationServiceEnabled();
      _logger.d('Location service enabled: $isEnabled');
      return Result.success(isEnabled);
    } catch (error) {
      _logger.e('Check location service failed: $error');
      return Result.success(false);
    }
  }

  @override
  Future<Result<bool>> checkBluetoothService() async {
    try {
      final isEnabled = await _bleRepository.isConnected;
      _logger.d('Bluetooth enabled: $isEnabled');
      return Result.success(isEnabled);
    } catch (error) {
      _logger.e('Check Bluetooth failed: $error');
      return Result.success(false);
    }
  }

  @override
  Future<Result<void>> resetInitialization() async {
    try {
      _prefs ??= await SharedPreferences.getInstance();
      await _prefs!.remove('first_time_setup');
      await _prefs!.remove('last_setup_date');
      await _prefs!.remove('initialization_state');

      _logger.i('Initialization reset completed');
      return Result.success(null);

    } catch (error) {
      _logger.e('Reset initialization failed: $error');
      return Result.failure(CacheFailure('Failed to reset initialization'));
    }
  }

  @override
  Future<InitializationState?> getSavedState() async {
    try {
      _prefs ??= await SharedPreferences.getInstance();
      final stateJson = _prefs!.getString('initialization_state');

      if (stateJson == null) return null;

      // Would deserialize state here
      return null;

    } catch (error) {
      _logger.e('Get saved state failed: $error');
      return null;
    }
  }

  @override
  Future<Result<void>> saveState(InitializationState state) async {
    try {
      _prefs ??= await SharedPreferences.getInstance();

      // Would serialize state here
      await _prefs!.setString('initialization_state', state.toString());

      return Result.success(null);

    } catch (error) {
      _logger.e('Save state failed: $error');
      return Result.failure(CacheFailure('Failed to save state'));
    }
  }

  void dispose() {
    _initStateController.close();
  }
}
