import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/config/app_config.dart';
import 'api_error_interceptor.dart';
import 'api_log_interceptor.dart';

/// The shared HTTP client. Feature data classes use this; widgets never do.
final apiClientProvider = Provider<Dio>((ref) {
  final dio = createApiClient(ref.watch(appConfigProvider));
  ref.onDispose(dio.close);
  return dio;
});

Dio createApiClient(AppConfig config) {
  const timeout = Duration(seconds: 20);
  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: timeout,
      sendTimeout: timeout,
      receiveTimeout: timeout,
      headers: {Headers.acceptHeader: Headers.jsonContentType},
    ),
  );
  dio.interceptors.addAll([ApiLogInterceptor(), ApiErrorInterceptor()]);
  return dio;
}
