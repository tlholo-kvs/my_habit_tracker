import 'package:flutter_test/flutter_test.dart';
import 'package:my_habit_tracker/credential_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MemorySecureStorage {
  final values = <String, String>{};

  Future<String?> read(String key) async => values[key];

  Future<void> write(String key, String value) async {
    values[key] = value;
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('saves and loads credentials using secure storage', () async {
    final storage = _MemorySecureStorage();
    final credentialStore = CredentialStore(
      readSecureData: storage.read,
      writeSecureData: storage.write,
    );

    await credentialStore.saveCredentials(
      email: 'person@example.com',
      password: 'passphrase',
    );
    final credentials = await credentialStore.loadCredentials();

    expect(credentials?.email, 'person@example.com');
    expect(credentials?.password, 'passphrase');
  });

  test('migrates existing plaintext credentials and removes the old value',
      () async {
    const serializedCredentials =
        '{"email":"person@example.com","password":"passphrase"}';
    SharedPreferences.setMockInitialValues({
      'registered_credentials': serializedCredentials,
    });
    final storage = _MemorySecureStorage();
    final credentialStore = CredentialStore(
      readSecureData: storage.read,
      writeSecureData: storage.write,
    );

    final credentials = await credentialStore.loadCredentials();
    final preferences = await SharedPreferences.getInstance();

    expect(credentials?.email, 'person@example.com');
    expect(credentials?.password, 'passphrase');
    expect(storage.values['registered_credentials'], serializedCredentials);
    expect(preferences.containsKey('registered_credentials'), isFalse);
  });

  test('returns null when no credentials have been registered', () async {
    final storage = _MemorySecureStorage();
    final credentialStore = CredentialStore(
      readSecureData: storage.read,
      writeSecureData: storage.write,
    );

    expect(await credentialStore.loadCredentials(), isNull);
  });
}
