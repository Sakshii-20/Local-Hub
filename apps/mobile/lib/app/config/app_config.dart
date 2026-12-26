import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppEnvironment { development, staging, production }

/// Build-time settings, passed with `--dart-define-from-file`.
///
/// Values are compiled into the app and can be read by anyone who has it,
/// so they must never be secrets.
class AppConfig {
  const AppConfig({required this.environment, required this.apiBaseUrl});

  factory AppConfig.fromEnvironment() => AppConfig.fromValues(
    environment: const String.fromEnvironment(
      'APP_ENV',
      defaultValue: 'development',
    ),
    apiBaseUrl: const String.fromEnvironment('API_BASE_URL'),
  );

  /// Throws [ArgumentError] for an unknown environment, or for a production
  /// address that does not use HTTPS.
  factory AppConfig.fromValues({
    required String environment,
    required String apiBaseUrl,
  }) {
    final parsed = AppEnvironment.values.byName(environment);
    if (parsed == AppEnvironment.production &&
        apiBaseUrl.isNotEmpty &&
        !apiBaseUrl.startsWith('https://')) {
      throw ArgumentError.value(apiBaseUrl, 'API_BASE_URL', 'must use https');
    }
    return AppConfig(environment: parsed, apiBaseUrl: apiBaseUrl);
  }

  final AppEnvironment environment;

  /// Empty when not configured. No screen calls the API yet.
  final String apiBaseUrl;
}

/// Overridden in `main` and in tests.
final appConfigProvider = Provider<AppConfig>(
  (ref) => throw UnimplementedError('appConfigProvider was not overridden'),
);
