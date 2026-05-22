import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Debug-only logging with Authorization redaction.
class DioSafeLogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint('[HTTP] ${options.method} ${options.uri}');
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      final status = err.response?.statusCode;
      debugPrint('[HTTP] ERROR $status ${err.requestOptions.path}');
    }
    handler.next(err);
  }
}
