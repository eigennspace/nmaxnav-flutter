import 'package:dio/dio.dart';
import 'package:nmaxnav_flutter/core/config/app_config.dart';
import 'package:nmaxnav_flutter/core/network/api_interceptors.dart';
import 'package:nmaxnav_flutter/core/network/network_info.dart';

/// Dio HTTP client wrapper with configured interceptors and settings.
class DioClient {
  late final Dio _dio;

  DioClient({
    required AppConfig config,
    Duration? connectTimeout,
    Duration? receiveTimeout,
  }) {
    _dio = Dio(BaseOptions(
      connectTimeout: connectTimeout ?? const Duration(seconds: 15),
      receiveTimeout: receiveTimeout ?? const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'User-Agent': 'NMaxNavigator/1.0.0',
      },
    ));

    // Add interceptors
    _dio.interceptors.addAll([
      LoggingInterceptor(),
      RetryInterceptor(),
      AuthInterceptor(),
      ErrorInterceptor(),
    ]);
  }

  /// Get the Dio instance for direct usage
  Dio get dio => _dio;

  /// Create a new Dio client with custom base options
  static Dio createDio({
    String? baseUrl,
    Map<String, String>? headers,
    Duration? timeout,
  }) {
    return Dio(BaseOptions(
      baseUrl: baseUrl ?? '',
      connectTimeout: timeout ?? const Duration(seconds: 15),
      receiveTimeout: timeout ?? const Duration(seconds: 15),
      headers: headers,
    ));
  }
}

/// Logging interceptor for API requests and responses
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('📡 API Request: ${options.method} ${options.uri}');
    if (options.data != null) {
      print('📤 Request Data: ${options.data}');
    }
    if (options.queryParameters.isNotEmpty) {
      print('📤 Query Params: ${options.queryParameters}');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('✅ API Response: ${response.statusCode} ${response.requestOptions.uri}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('❌ API Error: ${err.requestOptions.uri}');
    print('❌ Error: ${err.message}');
    print('❌ Type: ${err.type}');
    handler.next(err);
  }
}

/// Retry interceptor for automatic retry on failure
class RetryInterceptor extends Interceptor {
  final int maxRetries;
  final Duration retryDelay;

  RetryInterceptor({
    this.maxRetries = 3,
    this.retryDelay = const Duration(seconds: 1),
  });

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (_shouldRetry(err)) {
      final retries = err.requestOptions.extra['retries'] ?? 0;

      if (retries < maxRetries) {
        print('🔄 Retrying request (${retries + 1}/$maxRetries)...');

        // Update retry count
        err.requestOptions.extra['retries'] = retries + 1;

        // Retry after delay
        Future.delayed(retryDelay, () {
          Dio().fetch(err.requestOptions).then(
            (response) => handler.resolve(response),
            onError: (e) => handler.reject(e),
          );
        });

        return;
      }
    }

    handler.next(err);
  }

  bool _shouldRetry(DioException err) {
    return err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.connectionError ||
        (err.response?.statusCode != null &&
         err.response!.statusCode! >= 500);
  }
}

/// Authentication interceptor (placeholder for future implementation)
class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add authentication headers here if needed
    // final token = getAuthToken();
    // if (token != null) {
    //   options.headers['Authorization'] = 'Bearer $token';
    // }
    handler.next(options);
  }
}

/// Error interceptor for consistent error handling
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Transform Dio exceptions to application exceptions
    final exception = _transformException(err);
    handler.next(err);
  }

  dynamic _transformException(DioException err) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return err;
      case DioExceptionType.badResponse:
        return err;
      case DioExceptionType.cancel:
        return err;
      case DioExceptionType.connectionError:
        return err;
      case DioExceptionType.unknown:
        return err;
      default:
        return err;
    }
  }
}
