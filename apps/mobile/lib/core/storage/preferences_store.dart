import 'package:shared_preferences/shared_preferences.dart';

import 'key_value_store.dart';

/// Plain, unencrypted storage for non-sensitive preferences only.
/// Never store tokens, OTPs, passwords or personal data here.
class PreferencesStore implements KeyValueStore {
  PreferencesStore([SharedPreferencesAsync? preferences])
    : _preferences = preferences ?? SharedPreferencesAsync();

  final SharedPreferencesAsync _preferences;

  @override
  Future<String?> read(String key) => _preferences.getString(key);

  @override
  Future<void> write(String key, String value) =>
      _preferences.setString(key, value);

  @override
  Future<void> delete(String key) => _preferences.remove(key);
}
