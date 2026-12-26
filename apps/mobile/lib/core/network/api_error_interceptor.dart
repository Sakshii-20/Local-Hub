import 'package:dio/dio.dart';

import '../errors/api_exception.dart';

/// Puts an [ApiException] in `DioException.error` for every failed request.
class ApiErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    handler.next(err.copyWith(error: toApiException(err)));
  }

  static ApiException toApiException(DioException err) {
    final status = err.response?.statusCode;
    final type = switch (err.type) {
      DioExceptionType.connectionError => ApiErrorType.network,
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout => ApiErrorType.timeout,
      DioExceptionType.cancel => ApiErrorType.cancelled,
      DioExceptionType.badResponse => _typeForStatus(status),
      _ => ApiErrorType.unknown,
    };
    return ApiException(
      type,
      _serverMessage(err.response?.data) ?? 'Request failed',
      statusCode: status,
    );
  }

  static ApiErrorType _typeForStatus(int? status) => switch (status) {
    401 => ApiErrorType.unauthorized,
    403 => ApiErrorType.forbidden,
    404 => ApiErrorType.notFound,
    final code? when code >= 500 => ApiErrorType.server,
    final code? when code >= 400 => ApiErrorType.invalidRequest,
    _ => ApiErrorType.unknown,
  };

  /// NestJS sends `message` as a string, or as a list for validation errors.
  static String? _serverMessage(Object? data) {
    if (data case {'message': final String message}) return message;
    if (data case {'message': final List<Object?> messages}) {
      return messages.join(', ');
    }
    return null;
  }
}
