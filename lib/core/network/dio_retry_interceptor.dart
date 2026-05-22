import 'dart:async';
import 'package:dio/dio.dart';

/// Retries idempotent requests on transient network/server failures.
class DioRetryInterceptor extends Interceptor {
  DioRetryInterceptor(
    this._dio, {
    this.maxRetries = 2,
    this.baseDelay = const Duration(milliseconds: 400),
  });

  final Dio _dio;
  final int maxRetries;
  final Duration baseDelay;

  static const _retryMethods = {'GET', 'HEAD', 'OPTIONS'};

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final attempt = (options.extra['retry_attempt'] as int?) ?? 0;

    if (!_shouldRetry(err, options.method) || attempt >= maxRetries) {
      handler.next(err);
      return;
    }

    final delay = baseDelay * (attempt + 1);
    await Future<void>.delayed(delay);

    options.extra['retry_attempt'] = attempt + 1;

    try {
      final response = await _dio.fetch(options);
      handler.resolve(response);
    } catch (e) {
      if (e is DioException) {
        handler.next(e);
      } else {
        handler.next(err);
      }
    }
  }

  bool _shouldRetry(DioException err, String method) {
    if (!_retryMethods.contains(method.toUpperCase())) return false;
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout ||
        err.type == DioExceptionType.connectionError) {
      return true;
    }
    final code = err.response?.statusCode;
    return code == 502 || code == 503 || code == 504;
  }
}
