import 'package:freezed_annotation/freezed_annotation.dart';

part 'initialization_state.freezed.dart';

/// Initialization state for the app startup process
@freezed
class InitializationState with _$InitializationState {
  const factory InitializationState.initial() = _Initial;
  const factory InitializationState.checkingPermissions() = _CheckingPermissions;
  const factory InitializationState.requestingPermissions() = _RequestingPermissions;
  const factory InitializationState.initializingServices({
    @Default(0) int progress,
    @Default('') String currentStep,
  }) = _InitializingServices;
  const factory InitializationState.loadingDatabase() = _LoadingDatabase;
  const factory InitializationState.connectingServices() = _ConnectingServices;
  const factory InitializationState.complete() = _Complete;
  const factory InitializationState.error({
    required String message,
    @Default(false) bool isCritical,
    @Default('') String errorType,
  }) = _Error;
}

/// App initialization configuration
class InitializationConfig {
  final bool checkPermissions;
  final bool initializeServices;
  final bool loadDatabase;
  final bool checkLocationService;
  final bool checkBluetoothService;
  final int timeoutSeconds;

  const InitializationConfig({
    this.checkPermissions = true,
    this.initializeServices = true,
    this.loadDatabase = true,
    this.checkLocationService = true,
    this.checkBluetoothService = true,
    this.timeoutSeconds = 30,
  });

  /// Create configuration for first-time setup
  factory InitializationConfig.firstTime() {
    return const InitializationConfig(
      checkPermissions: true,
      initializeServices: true,
      loadDatabase: true,
      checkLocationService: true,
      checkBluetoothService: true,
      timeoutSeconds: 60,
    );
  }

  /// Create minimal configuration for quick restart
  factory InitializationConfig.quickRestart() {
    return const InitializationConfig(
      checkPermissions: false,
      initializeServices: false,
      loadDatabase: false,
      checkLocationService: false,
      checkBluetoothService: false,
      timeoutSeconds: 10,
    );
  }
}

/// Initialization result
class InitializationResult {
  final bool success;
  final String? errorMessage;
  final List<String> completedSteps;
  final List<String> failedSteps;
  final Duration initializationTime;

  const InitializationResult({
    required this.success,
    this.errorMessage,
    required this.completedSteps,
    required this.failedSteps,
    required this.initializationTime,
  });

  /// Create successful result
  factory InitializationResult.success({
    required List<String> completedSteps,
    required Duration initializationTime,
  }) {
    return InitializationResult(
      success: true,
      completedSteps: completedSteps,
      failedSteps: const [],
      initializationTime: initializationTime,
    );
  }

  /// Create failed result
  factory InitializationResult.failure({
    required String errorMessage,
    required List<String> completedSteps,
    required List<String> failedSteps,
    required Duration initializationTime,
  }) {
    return InitializationResult(
      success: false,
      errorMessage: errorMessage,
      completedSteps: completedSteps,
      failedSteps: failedSteps,
      initializationTime: initializationTime,
    );
  }

  @override
  String toString() {
    return 'InitializationResult('
        'success: $success, '
        'completed: ${completedSteps.length}, '
        'failed: ${failedSteps.length}, '
        'time: ${initializationTime.inSeconds}s'
        ')';
  }
}
