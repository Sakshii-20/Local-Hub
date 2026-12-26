# mobile

The Aaspaas Flutter app. One app serves both customers and shop owners.

```text
lib/
  main.dart        Entry point
  app/             Root widget and app-wide setup
  features/<name>/ One folder per feature
test/              Mirrors lib/
```

From this folder:

```sh
flutter pub get
flutter run          # on a connected Android phone
flutter analyze
flutter test
dart format .
flutter build apk    # release APK, signed with the debug key
```

Android application ID and iOS bundle ID: `com.aaspaas.app`. iOS builds need macOS.
