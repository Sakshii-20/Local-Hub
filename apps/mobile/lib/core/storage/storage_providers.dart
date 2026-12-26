import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'key_value_store.dart';
import 'preferences_store.dart';
import 'secure_store.dart';

final preferencesStoreProvider = Provider<KeyValueStore>(
  (ref) => PreferencesStore(),
);

final secureStoreProvider = Provider<KeyValueStore>(
  (ref) => const SecureStore(),
);
