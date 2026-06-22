/// Base exception class for application-specific exceptions.
abstract class AppException implements Exception {
  final String message;
  final int? code;

  const AppException(this.message, {this.code});

  @override
  String toString() => message;
}

// Network exceptions
class ServerException extends AppException {
  const ServerException(super.message, {super.code});

  @override
  String toString() => 'ServerException: $message';
}

class NetworkException extends AppException {
  const NetworkException(super.message, {super.code});

  @override
  String toString() => 'NetworkException: $message';
}

class CacheException extends AppException {
  const CacheException(super.message, {super.code});

  @override
  String toString() => 'CacheException: $message';
}

class ParsingException extends AppException {
  const ParsingException(super.message, {super.code});

  @override
  String toString() => 'ParsingException: $message';
}

// BLE exceptions
class BLEException extends AppException {
  const BLEException(super.message, {super.code});

  @override
  String toString() => 'BLEException: $message';
}

class ConnectionException extends AppException {
  const ConnectionException(super.message, {super.code});

  @override
  String toString() => 'ConnectionException: $message';
}

// Location exceptions
class LocationException extends AppException {
  const LocationException(super.message, {super.code});

  @override
  String toString() => 'LocationException: $message';
}

class PermissionException extends AppException {
  const PermissionException(super.message, {super.code});

  @override
  String toString() => 'PermissionException: $message';
}

// Validation exceptions
class ValidationException extends AppException {
  const ValidationException(super.message, {super.code});

  @override
  String toString() => 'ValidationException: $message';
}

// Configuration exceptions
class ConfigurationException extends AppException {
  const ConfigurationException(super.message, {super.code});

  @override
  String toString() => 'ConfigurationException: $message';
}

// Dio specific exception
class CancelException implements Exception {
  final String message;

  const CancelException(this.message);

  @override
  String toString() => 'CancelException: $message';
}
