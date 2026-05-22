import 'dart:async';
import 'package:dio/dio.dart';

/// Typed API failure with a user-facing Swahili/English message.
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final String? code;
  final Object? cause;

  const ApiException({
    required this.message,
    this.statusCode,
    this.code,
    this.cause,
  });

  @override
  String toString() => message;
}

/// Maps [DioException] and backend envelopes to [ApiException].
class ApiErrorMapper {
  ApiErrorMapper._();

  static String toUserMessage(Object error) {
    if (error is ApiException) return error.message;
    if (error is TimeoutException) {
      return 'Ombi limechukua muda mrefu. Jaribu tena.';
    }
    if (error is DioException) {
      return fromDio(error).message;
    }
    final msg = error.toString().toLowerCase();
    if (msg.contains('429') || msg.contains('too many')) {
      return 'Maombi mengi sana. Subiri kidogo kisha jaribu tena.';
    }
    if (msg.contains('network') || msg.contains('connection') || msg.contains('socket')) {
      return 'Hakuna muunganiko wa mtandao';
    }
    return 'Hitilafu imetokea. Jaribu tena';
  }

  static ApiException fromDio(DioException error) {
    final status = error.response?.statusCode;
    final backendMessage = _extractBackendMessage(error.response?.data);

    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return ApiException(
        message: 'Ombi limechukua muda mrefu. Jaribu tena.',
        statusCode: status,
        code: 'timeout',
        cause: error,
      );
    }

    if (error.type == DioExceptionType.cancel) {
      return ApiException(
        message: error.message?.trim().isNotEmpty == true
            ? error.message!.trim()
            : 'Ombi limesitishwa',
        statusCode: status,
        code: 'cancelled',
        cause: error,
      );
    }

    if (error.type == DioExceptionType.connectionError) {
      return ApiException(
        message: 'Hakuna muunganiko wa mtandao',
        statusCode: status,
        code: 'network',
        cause: error,
      );
    }

    if (status == 401) {
      return ApiException(
        message: 'Tafadhali ingia tena',
        statusCode: 401,
        code: 'unauthorized',
        cause: error,
      );
    }

    if (status == 429) {
      return ApiException(
        message: 'Maombi mengi sana. Subiri kidogo kisha jaribu tena.',
        statusCode: 429,
        code: 'rate_limited',
        cause: error,
      );
    }

    if (status == 409) {
      return ApiException(
        message: backendMessage ?? 'Taarifa hii tayari ipo',
        statusCode: 409,
        code: 'conflict',
        cause: error,
      );
    }

    if (status != null && status >= 500) {
      return ApiException(
        message: 'Seva haipatikani kwa sasa. Jaribu tena baadaye.',
        statusCode: status,
        code: 'server',
        cause: error,
      );
    }

    if (backendMessage != null && backendMessage.isNotEmpty) {
      return ApiException(
        message: backendMessage,
        statusCode: status,
        code: 'api',
        cause: error,
      );
    }

    final raw = error.message?.toLowerCase() ?? '';
    if (raw.contains('invalid credentials')) {
      return ApiException(
        message: 'Barua pepe au nywila si sahihi',
        statusCode: status,
        code: 'auth',
        cause: error,
      );
    }

    return ApiException(
      message: 'Hitilafu imetokea. Jaribu tena',
      statusCode: status,
      code: 'unknown',
      cause: error,
    );
  }

  static String? _extractBackendMessage(dynamic data) {
    if (data is! Map) return null;
    final map = Map<String, dynamic>.from(data);
    final message = map['message'];
    if (message is String && message.trim().isNotEmpty) {
      return message.trim();
    }
    final nested = map['data'];
    if (nested is Map) {
      final nestedMap = Map<String, dynamic>.from(nested);
      final inner = nestedMap['message'];
      if (inner is String && inner.trim().isNotEmpty) {
        return inner.trim();
      }
    }
    return null;
  }
}
