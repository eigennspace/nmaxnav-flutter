/// Base class for all failures in the application.
/// Failures represent error states that can be recovered from or handled gracefully.
abstract class Failure {
  final String message;
  final int? code;
  final dynamic originalError;

  const Failure(
    this.message, {
    this.code,
    this.originalError,
  });

  @override
  String toString() => 'Failure: $message${code != null ? ' (code: $code)' : ''}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure && runtimeType == other.runtimeType && message == other.message && code == other.code;

  @override
  int get hashCode => message.hashCode ^ code.hashCode;
}

// Network-related failures
class NetworkFailure extends Failure {
  const NetworkFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'NetworkFailure: $message';
}

class ServerFailure extends Failure {
  const ServerFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'ServerFailure: $message';
}

class TimeoutFailure extends Failure {
  const TimeoutFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'TimeoutFailure: $message';
}

// BLE-related failures
class BLEFailure extends Failure {
  const BLEFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'BLEFailure: $message';
}

class BLEConnectionFailure extends Failure {
  const BLEConnectionFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'BLEConnectionFailure: $message';
}

class BLEScanFailure extends Failure {
  const BLEScanFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'BLEScanFailure: $message';
}

class BLETransferFailure extends Failure {
  const BLETransferFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'BLETransferFailure: $message';
}

// Location-related failures
class LocationFailure extends Failure {
  const LocationFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'LocationFailure: $message';
}

class GPSFailure extends Failure {
  const GPSFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'GPSFailure: $message';
}

class LocationPermissionFailure extends Failure {
  const LocationPermissionFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'LocationPermissionFailure: $message';
}

// Permission-related failures
class PermissionFailure extends Failure {
  const PermissionFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'PermissionFailure: $message';
}

class BluetoothPermissionFailure extends Failure {
  const BluetoothPermissionFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'BluetoothPermissionFailure: $message';
}

// Storage-related failures
class CacheFailure extends Failure {
  const CacheFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'CacheFailure: $message';
}

class DatabaseFailure extends Failure {
  const DatabaseFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'DatabaseFailure: $message';
}

class StorageFailure extends Failure {
  const StorageFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'StorageFailure: $message';
}

// Navigation-related failures
class NavigationFailure extends Failure {
  const NavigationFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'NavigationFailure: $message';
}

class RouteCalculationFailure extends Failure {
  const RouteCalculationFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'RouteCalculationFailure: $message';
}

class RouteDecodeFailure extends Failure {
  const RouteDecodeFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'RouteDecodeFailure: $message';
}

// Search-related failures
class SearchFailure extends Failure {
  const SearchFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'SearchFailure: $message';
}

// Parsing failures
class ParsingFailure extends Failure {
  const ParsingFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'ParsingFailure: $message';
}

class JSONParsingFailure extends Failure {
  const JSONParsingFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'JSONParsingFailure: $message';
}

// Validation failures
class ValidationFailure extends Failure {
  const ValidationFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'ValidationFailure: $message';
}

// Configuration failures
class ConfigurationFailure extends Failure {
  const ConfigurationFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'ConfigurationFailure: $message';
}

// Initialization failures
class InitializationFailure extends Failure {
  const InitializationFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'InitializationFailure: $message';
}

// Generic unknown failure
class UnknownFailure extends Failure {
  const UnknownFailure(
    super.message, {
    super.code,
    super.originalError,
  });

  @override
  String toString() => 'UnknownFailure: $message';
}

// Helper function to convert exceptions to failures
Failure exceptionToFailure(dynamic exception) {
  if (exception is Failure) {
    return exception;
  }

  final message = exception.toString();

  // Try to match common patterns
  if (message.toLowerCase().contains('network') || message.toLowerCase().contains('socket')) {
    return NetworkFailure(message, originalError: exception);
  }
  if (message.toLowerCase().contains('timeout')) {
    return TimeoutFailure(message, originalError: exception);
  }
  if (message.toLowerCase().contains('permission')) {
    return PermissionFailure(message, originalError: exception);
  }
  if (message.toLowerCase().contains('bluetooth') || message.toLowerCase().contains('ble')) {
    return BLEFailure(message, originalError: exception);
  }
  if (message.toLowerCase().contains('location') || message.toLowerCase().contains('gps')) {
    return LocationFailure(message, originalError: exception);
  }
  if (message.toLowerCase().contains('database') || message.toLowerCase().contains('sqlite')) {
    return DatabaseFailure(message, originalError: exception);
  }
  if (message.toLowerCase().contains('cache')) {
    return CacheFailure(message, originalError: exception);
  }
  if (message.toLowerCase().contains('parse') || message.toLowerCase().contains('json')) {
    return ParsingFailure(message, originalError: exception);
  }
  if (message.toLowerCase().contains('validation')) {
    return ValidationFailure(message, originalError: exception);
  }

  return UnknownFailure(message, originalError: exception);
}
