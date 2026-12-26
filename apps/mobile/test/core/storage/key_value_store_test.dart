import 'package:aaspaas/core/storage/key_value_store.dart';
import 'package:aaspaas/core/storage/preferences_store.dart';
import 'package:aaspaas/core/storage/secure_store.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    FlutterSecureStorage.setMockInitialValues({});
  });

  final stores = <String, KeyValueStore Function()>{
    'PreferencesStore': PreferencesStore.new,
    'SecureStore': () => const SecureStore(),
  };

  for (final MapEntry(key: name, value: create) in stores.entries) {
    test('$name writes, reads and deletes', () async {
      final store = create();

      await store.write('key', 'value');
      expect(await store.read('key'), 'value');

      await store.delete('key');
      expect(await store.read('key'), isNull);
    });
  }
}
