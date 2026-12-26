# 0004: Mobile app foundation

**Status:** Accepted (STORY-002)

- Riverpod for state and dependency injection, GoRouter for navigation, Dio for HTTP.
- `shared_preferences` for non-sensitive preferences, `flutter_secure_storage` for sensitive data,
  both behind the small `KeyValueStore` interface.
- `cached_network_image` behind `AppNetworkImage`.
- Settings come from `--dart-define-from-file`, so no address is hard-coded.
- No code generation, so no `build_runner`. No SVG assets, so no `flutter_svg`.
- Android backup is disabled, because restored secure storage cannot be decrypted.
