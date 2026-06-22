import 'package:flutter/foundation.dart';
import 'package:nmaxnav_flutter/core/error/failures.dart';
import 'package:nmaxnav_flutter/core/utils/result.dart';
import 'package:nmaxnav_flutter/core/utils/logger.dart';

/// Central error handler for the application.
/// Provides consistent error handling, logging, and user notification.
class ErrorHandler {
  final Logger _logger;

  ErrorHandler({required Logger logger}) : _logger = logger;

  /// Handle a failure by logging it and optionally showing it to the user.
  void handleFailure(
    Failure failure, {
    void Function(String message)? showToUser,
    void Function()? onRetry,
    bool logError = true,
  }) {
    if (logError) {
      _logFailure(failure);
    }

    // Show user-friendly message
    final userMessage = _getUserFriendlyMessage(failure);
    showToUser?.call(userMessage);

    // Log retry availability
    if (onRetry != null && _isRetryable(failure)) {
      _logger.d('Retry is available for: ${failure.runtimeType}');
    }
  }

  /// Handle an exception by converting it to a failure and handling it.
  void handleException(
    dynamic exception, {
    void Function(String message)? showToUser,
    void Function()? onRetry,
    bool logError = true,
  }) {
    final failure = exceptionToFailure(exception);
    handleFailure(
      failure,
      showToUser: showToUser,
      onRetry: onRetry,
      logError: logError,
    );
  }

  /// Handle a result, executing appropriate callbacks.
  void handleResult<T>(
    Result<T> result, {
    void Function(T data)? onSuccess,
    void Function(Failure failure)? onFailure,
    void Function(String message)? showToUser,
  }) {
    result.fold(
      (failure) {
        handleFailure(failure, showToUser: showToUser);
        onFailure?.call(failure);
      },
      (data) {
        onSuccess?.call(data);
      },
    );
  }

  /// Check if a failure is retryable.
  bool isRetryable(Failure failure) {
    return _isRetryable(failure);
  }

  /// Get user-friendly message for a failure.
  String getUserMessage(Failure failure) {
    return _getUserFriendlyMessage(failure);
  }

  // Private helper methods

  void _logFailure(Failure failure) {
    switch (failure) {
      case NetworkFailure():
        _logger.e('Network error: ${failure.message}', error: failure.originalError);
        break;
      case ServerFailure():
        _logger.e('Server error: ${failure.message}', error: failure.originalError);
        break;
      case TimeoutFailure():
        _logger.w('Timeout: ${failure.message}');
        break;
      case BLEFailure():
        _logger.e('BLE error: ${failure.message}', error: failure.originalError);
        break;
      case BLEConnectionFailure():
        _logger.e('BLE connection failed: ${failure.message}');
        break;
      case LocationFailure():
        _logger.e('Location error: ${failure.message}');
        break;
      case GPSFailure():
        _logger.w('GPS issue: ${failure.message}');
        break;
      case PermissionFailure():
        _logger.w('Permission denied: ${failure.message}');
        break;
      case CacheFailure():
        _logger.d('Cache error: ${failure.message}');
        break;
      case DatabaseFailure():
        _logger.e('Database error: ${failure.message}', error: failure.originalError);
        break;
      case NavigationFailure():
        _logger.e('Navigation error: ${failure.message}');
        break;
      case RouteCalculationFailure():
        _logger.w('Route calculation failed: ${failure.message}');
        break;
      case ValidationFailure():
        _logger.d('Validation error: ${failure.message}');
        break;
      default:
        _logger.e('Error: ${failure.message}', error: failure.originalError);
    }
  }

  bool _isRetryable(Failure failure) {
    return switch (failure.runtimeType) {
      NetworkFailure || TimeoutFailure || BLEConnectionFailure || GPSFailure => true,
      _ => false,
    };
  }

  String _getUserFriendlyMessage(Failure failure) {
    return switch (failure.runtimeType) {
      NetworkFailure => 'Network connection issue. Please check your internet connection.',
      TimeoutFailure => 'Request timed out. Please try again.',
      ServerFailure => 'Server error. Please try again later.',
      BLEFailure => 'Bluetooth connection issue.',
      BLEConnectionFailure => 'Failed to connect to device.',
      BLEScanFailure => 'No devices found. Make sure your device is powered on.',
      BLETransferFailure => 'Data transfer failed.',
      LocationFailure => 'Unable to get your location.',
      GPSFailure => 'GPS signal issue. Please ensure location services are enabled.',
      LocationPermissionFailure => 'Location permission is required for navigation.',
      PermissionFailure => 'Permission denied. Please grant the required permissions.',
      BluetoothPermissionFailure => 'Bluetooth permission is required for device connection.',
      CacheFailure => 'Cache error. Please try again.',
      DatabaseFailure => 'Database error. Please restart the app.',
      NavigationFailure => 'Navigation error.',
      RouteCalculationFailure => 'Unable to calculate route. Please try a different destination.',
      RouteDecodeFailure => 'Route data error.',
      SearchFailure => 'Search failed. Please try again.',
      ParsingFailure => 'Data parsing error.',
      ValidationFailure => 'Invalid input. Please check your data.',
      ConfigurationFailure => 'Configuration error.',
      InitializationFailure => 'Initialization failed.',
      UnknownFailure => 'An unexpected error occurred.',
      _ => 'An error occurred.',
    };
  }
}

// Extension for easy error handling
extension ErrorHandlerExtension on Failure {
  bool get isRetryable {
    return ErrorHandler(logger: Logger()).isRetryable(this);
  }

  String get userMessage {
    return ErrorHandler(logger: Logger()).getUserMessage(this);
  }
}

// Async error handler for use in async contexts
class AsyncErrorHandler {
  final ErrorHandler _errorHandler;

  AsyncErrorHandler({required Logger logger}) : _errorHandler = ErrorHandler(logger: logger);

  /// Execute an async function and handle any errors.
  Future<Result<T>> execute<T>(
    Future<T> Function() fn, {
    void Function(String message)? showToUser,
  }) async {
    try {
      final result = await fn();
      return Result.success(result);
    } catch (e) {
      _errorHandler.handleException(e, showToUser: showToUser);
      return Result.failure(exceptionToFailure(e));
    }
  }

  /// Execute multiple async operations in sequence, stopping at first error.
  Future<Result<List<T>>> executeSequence<T>(
    List<Future<T> Function()> functions, {
    void Function(String message)? showToUser,
  }) async {
    final results = <T>[];
    for (final fn in functions) {
      final result = await execute(fn, showToUser: showToUser);
      if (result.isFailure()) {
        return Result.failure(result.failureOrNull!);
      }
      results.add(result.dataOrNull!);
    }
    return Result.success(results);
  }

  /// Execute multiple async operations in parallel.
  Future<Result<List<T>>> executeParallel<T>(
    List<Future<T> Function()> functions, {
    void Function(String message)? showToUser,
  }) async {
    try {
      final results = await Future.wait(functions.map((fn) => fn()));
      return Result.success(results);
    } catch (e) {
      _errorHandler.handleException(e, showToUser: showToUser);
      return Result.failure(exceptionToFailure(e));
    }
  }
}

// Development-time error handler that provides detailed error information
class DevelopmentErrorHandler extends ErrorHandler {
  DevelopmentErrorHandler({required super.logger});

  @override
  void handleFailure(
    Failure failure, {
    void Function(String message)? showToUser,
    void Function()? onRetry,
    bool logError = true,
  }) {
    if (kDebugMode) {
      // Provide detailed error information in development
      final detailedMessage = '''
${failure.runtimeType}: ${failure.message}
Code: ${failure.code}
Original Error: ${failure.originalError}
Stack Trace: ${StackTrace.current}
''';
      _logger.e(detailedMessage);
    }

    super.handleFailure(
      failure,
      showToUser: showToUser,
      onRetry: onRetry,
      logError: logError,
    );
  }
}
