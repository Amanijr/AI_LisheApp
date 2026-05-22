import 'package:dio/dio.dart';
import 'api_endpoints.dart';

/// Client-side throttling for AI/auth endpoints (complements server rate limits).
class DioGuardInterceptor extends Interceptor {
  final Map<String, DateTime> _lastCallByPath = {};

  static const _throttledPaths = {
    ApiEndpoints.chat,
    ApiEndpoints.analyzePlate,
    ApiEndpoints.nutritionAnalyze,
    ApiEndpoints.generatePlan,
    ApiEndpoints.refresh,
  };

  static const _minInterval = Duration(seconds: 1);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final path = options.path;

    if (_throttledPaths.contains(path)) {
      final last = _lastCallByPath[path];
      if (last != null && DateTime.now().difference(last) < _minInterval) {
        handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.cancel,
            error: 'rate_limited',
            message: 'Tafadhali subiri kidogo kabla ya kujaribu tena',
          ),
        );
        return;
      }
      _lastCallByPath[path] = DateTime.now();
    }

    handler.next(options);
  }
}
