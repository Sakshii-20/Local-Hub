enum ApiErrorType {
  network,
  timeout,
  unauthorized,
  forbidden,
  notFound,
  invalidRequest,
  server,
  cancelled,
  unknown,
}

/// The one error type that API calls expose to the rest of the app.
class ApiException implements Exception {
  const ApiException(this.type, this.message, {this.statusCode});

  final ApiErrorType type;
  final String message;
  final int? statusCode;

  @override
  String toString() => 'ApiException(${type.name}, $statusCode): $message';
}
