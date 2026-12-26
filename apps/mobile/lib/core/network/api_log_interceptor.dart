import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Debug-only request and response log. Headers, query strings and bodies are
/// left out so tokens and personal data are never written to the console.
class ApiLogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _log('--> ${options.method} ${options.uri.path}');
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _log('<-- ${response.statusCode} ${response.requestOptions.uri.path}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _log('<-x ${err.response?.statusCode} ${err.requestOptions.uri.path}');
    handler.next(err);
  }

  void _log(String line) {
    if (kDebugMode) debugPrint(line);
  }
}
