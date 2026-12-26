# mobile

The Aaspaas Flutter app. One app serves both customers and shop owners.
Flutter 3.50.4, Dart 3.14.4.

## Structure

```text
lib/
  main.dart          Entry point: bindings, ProviderScope, configuration
  app/
    app.dart         Root widget
    config/          Build-time settings
    router/          Route paths and GoRouter
    theme/           Colours, spacing, radius, ThemeData
  core/
    constants/       App-wide constants
    errors/          ApiException
    network/         Dio client and interceptors
    storage/         Preferences and secure stores
    widgets/         Reusable widgets
  features/          One folder per feature: launch, customer, seller, profile
assets/              images/ and icons/ (registered), fonts/ (none yet)
config/              --dart-define-from-file settings
test/                Mirrors lib/
```

Folders such as `features/auth/`, `core/utils/` and `shared/` are created by the first story that
has code for them.

## Commands

From this folder:

```sh
flutter pub get
flutter run --dart-define-from-file=config/development.json
flutter analyze
flutter test
dart format lib test
flutter build apk --debug --dart-define-from-file=config/development.json
```

From the repository root: `pnpm dev:mobile`, `pnpm nx lint mobile`, `pnpm nx test mobile`,
`pnpm nx build mobile -c debug`, and `pnpm nx build mobile` (release APK, signed with the debug
key, no API address configured).

## Configuration

| Setting        | Meaning                                                        |
| -------------- | -------------------------------------------------------------- |
| `APP_ENV`      | `development` (default), `staging` or `production`             |
| `API_BASE_URL` | Backend address. Empty by default. Production requires `https` |

These are compiled into the app, so never put secrets in them.

To reach a backend on your PC from a USB-connected phone, run `adb reverse tcp:3000 tcp:3000`.

## Conventions

- Screens never call Dio. API calls belong in a feature's data classes, using `apiClientProvider`.
- Tokens and personal data go in `secureStoreProvider`, never `preferencesStoreProvider`.
- Add routes to `AppRoutes`; do not write path strings in screens.
- Use `AppNetworkImage` for network images.
- Import `material_ui/material_ui.dart`, not `flutter/material.dart`.

Android application ID and iOS bundle ID: `com.aaspaas.app`. iOS builds need macOS.
