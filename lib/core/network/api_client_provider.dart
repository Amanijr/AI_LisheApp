import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'api_endpoints.dart';
import 'dio_guard_interceptor.dart';
import 'dio_intercepotr.dart';
import 'dio_retry_interceptor.dart';
import 'dio_safe_log_interceptor.dart';

final dioClientProvider = Provider<Dio>((ref) {
  final options = BaseOptions(
    baseUrl: ApiEndpoints.baseUrl,
    connectTimeout: const Duration(seconds: 20),
    receiveTimeout: const Duration(seconds: 30),
    sendTimeout: const Duration(seconds: 30),
    headers: {'Content-Type': 'application/json'},
  );

  final dio = Dio(options);

  dio.interceptors.addAll([
    DioSafeLogInterceptor(),
    DioGuardInterceptor(),
    DioInterceptor(ref),
  ]);
  dio.interceptors.add(DioRetryInterceptor(dio, maxRetries: 2));

  return dio;
});

/// Longer timeouts for multipart / AI vision uploads.
Dio createUploadDio(Ref ref) {
  final dio = Dio(BaseOptions(
    baseUrl: ApiEndpoints.baseUrl,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 90),
    sendTimeout: const Duration(seconds: 90),
  ));
  dio.interceptors.addAll([
    DioSafeLogInterceptor(),
    DioGuardInterceptor(),
    DioInterceptor(ref),
  ]);
  return dio;
}
