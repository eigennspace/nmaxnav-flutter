import 'package:logger/logger.dart';
import 'package:nmaxnav_flutter/core/config/app_config.dart';

/// Application logger that provides consistent logging across the app.
class AppLogger {
  static AppLogger? _instance;
  static Logger? _logger;

  AppLogger._();

  static AppLogger get instance {
    _instance ??= AppLogger._();
    return _instance!;
  }

  /// Initialize the logger with the given configuration.
  static void initialize({
    required LogLevel level,
    required bool isProduction,
  }) {
    _logger = Logger(
      printer: PrettyPrinter(
        methodCount: 2,
        errorMethodCount: 8,
        lineLength: 120,
        colors: !isProduction,
        printEmojis: true,
        printTime: true,
        noBoxingByDefault: false,
      ),
      level: _convertLogLevel(level),
      output: isProduction ? _ProductionOutput() : null,
    );
  }

  static Level _convertLogLevel(LogLevel level) {
    return switch (level) {
      LogLevel.trace => Level.trace,
      LogLevel.debug => Level.debug,
      LogLevel.info => Level.info,
      LogLevel.warning => Level.warning,
      LogLevel.error => Level.error,
      LogLevel.fatal => Level.fatal,
      LogLevel.off => Level.off,
    };
  }

  /// Get the underlying logger instance.
  static Logger get logger {
    if (_logger == null) {
      throw Exception('Logger not initialized. Call AppLogger.initialize() first.');
    }
    return _logger!;
  }

  // Convenience methods
  static void d(String message, {Object? error, StackTrace? stackTrace}) {
    logger.d(message, error: error, stackTrace: stackTrace);
  }

  static void i(String message, {Object? error, StackTrace? stackTrace}) {
    logger.i(message, error: error, stackTrace: stackTrace);
  }

  static void w(String message, {Object? error, StackTrace? stackTrace}) {
    logger.w(message, error: error, stackTrace: stackTrace);
  }

  static void e(String message, {Object? error, StackTrace? stackTrace}) {
    logger.e(message, error: error, stackTrace: stackTrace);
  }

  static void t(String message, {Object? error, StackTrace? stackTrace}) {
    logger.t(message, error: error, stackTrace: stackTrace);
  }

  static void v(String message, {Object? error, StackTrace? stackTrace}) {
    logger.v(message, error: error, stackTrace: stackTrace);
  }

  static void wtf(String message, {Object? error, StackTrace? stackTrace}) {
    logger.wtf(message, error: error, stackTrace: stackTrace);
  }
}

/// Log levels for the application.
enum LogLevel {
  trace,
  debug,
  info,
  warning,
  error,
  fatal,
  off,
}

/// Production output that only logs errors and warnings.
class _ProductionOutput extends LogOutput {
  @override
  void output(OutputEvent event) {
    for (final line in event.lines) {
      if (event.level.index >= Level.warning.index) {
        // In production, you might want to send this to a remote logging service
        print(line); // Uncomment for now, but typically you'd use a remote service
      }
    }
  }
}

/// Extension to convert string log level to enum.
extension LogLevelExtension on String {
  LogLevel toLogLevel() {
    return switch (toUpperCase()) {
      'TRACE' => LogLevel.trace,
      'DEBUG' => LogLevel.debug,
      'INFO' => LogLevel.info,
      'WARNING' => LogLevel.warning,
      'ERROR' => LogLevel.error,
      'FATAL' => LogLevel.fatal,
      'OFF' => LogLevel.off,
      _ => LogLevel.info, // Default to INFO if unknown
    };
  }
}

/// Simple logger wrapper for use in the app.
class AppLoggerClass {
  AppLoggerClass();

  void d(String message, {Object? error, StackTrace? stackTrace}) {
    AppLogger.d(message, error: error, stackTrace: stackTrace);
  }

  void i(String message, {Object? error, StackTrace? stackTrace}) {
    AppLogger.i(message, error: error, stackTrace: stackTrace);
  }

  void w(String message, {Object? error, StackTrace? stackTrace}) {
    AppLogger.w(message, error: error, stackTrace: stackTrace);
  }

  void e(String message, {Object? error, StackTrace? stackTrace}) {
    AppLogger.e(message, error: error, stackTrace: stackTrace);
  }

  void t(String message, {Object? error, StackTrace? stackTrace}) {
    AppLogger.t(message, error: error, stackTrace: stackTrace);
  }

  void v(String message, {Object? error, StackTrace? stackTrace}) {
    AppLogger.v(message, error: error, stackTrace: stackTrace);
  }

  void wtf(String message, {Object? error, StackTrace? stackTrace}) {
    AppLogger.wtf(message, error: error, stackTrace: stackTrace);
  }
}
