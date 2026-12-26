import 'package:aaspaas/app/config/app_config.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads the environment and address', () {
    final config = AppConfig.fromValues(
      environment: 'staging',
      apiBaseUrl: 'https://example.test/api/v1',
    );

    expect(config.environment, AppEnvironment.staging);
    expect(config.apiBaseUrl, 'https://example.test/api/v1');
  });

  test('rejects an unknown environment', () {
    expect(
      () => AppConfig.fromValues(environment: 'prod', apiBaseUrl: ''),
      throwsArgumentError,
    );
  });

  test('requires https in production', () {
    expect(
      () => AppConfig.fromValues(
        environment: 'production',
        apiBaseUrl: 'http://example.test',
      ),
      throwsArgumentError,
    );
  });
}
