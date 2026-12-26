import 'dart:typed_data';

import 'package:aaspaas/app/config/app_config.dart';
import 'package:aaspaas/core/errors/api_exception.dart';
import 'package:aaspaas/core/network/api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

class _StubAdapter implements HttpClientAdapter {
  _StubAdapter(this.status, this.body);

  final int status;
  final String body;
  Uri? requested;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requested = options.uri;
    return ResponseBody.fromString(
      body,
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  const config = AppConfig(
    environment: AppEnvironment.development,
    apiBaseUrl: 'http://example.test/api/v1',
  );

  test('uses the configured base address', () async {
    final adapter = _StubAdapter(200, '{"status":"ok"}');
    final dio = createApiClient(config)..httpClientAdapter = adapter;

    await dio.get<Object>('/health');

    expect(adapter.requested.toString(), '${config.apiBaseUrl}/health');
  });

  for (final (status, type) in [
    (400, ApiErrorType.invalidRequest),
    (401, ApiErrorType.unauthorized),
    (403, ApiErrorType.forbidden),
    (404, ApiErrorType.notFound),
    (500, ApiErrorType.server),
  ]) {
    test('maps HTTP $status to ${type.name}', () async {
      final dio = createApiClient(config)
        ..httpClientAdapter = _StubAdapter(status, '{"message":["a","b"]}');

      await expectLater(
        dio.get<Object>('/x'),
        throwsA(
          isA<DioException>().having(
            (e) => e.error,
            'error',
            isA<ApiException>()
                .having((e) => e.type, 'type', type)
                .having((e) => e.message, 'message', 'a, b'),
          ),
        ),
      );
    });
  }
}
