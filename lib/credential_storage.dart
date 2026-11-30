import 'dart:convert';

import 'package:my_habit_tracker/data/shared_pref_hasher.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StoredCredentials {
  const StoredCredentials({required this.email, required this.password});

  final String email;
  final String password;
}

typedef SecureRead = Future<String?> Function(String key);
typedef SecureWrite = Future<void> Function(String key, String value);

class CredentialStore {
  CredentialStore({
    SecureRead? readSecureData,
    SecureWrite? writeSecureData,
  }) : _readSecureData =
           readSecureData ?? SecureStorageHelper.readSecureData,
       _writeSecureData =
           writeSecureData ?? SecureStorageHelper.writeSecureData;

  static const _credentialsKey = 'registered_credentials';
  final SecureRead _readSecureData;
  final SecureWrite _writeSecureData;

  Future<StoredCredentials?> loadCredentials() async {
    final serializedCredentials = await _readSecureData(_credentialsKey);
    if (serializedCredentials != null) {
      final credentials = _decodeCredentials(serializedCredentials);
      await _removeLegacyCredentials();
      return credentials;
    }

    final preferences = await SharedPreferences.getInstance();
    final legacyCredentials = preferences.getString(_credentialsKey);
    if (legacyCredentials == null) {
      return null;
    }

    final credentials = _decodeCredentials(legacyCredentials);
    await _writeSecureData(_credentialsKey, legacyCredentials);
    await _removeLegacyCredentials();
    return credentials;
  }

  Future<void> saveCredentials({
    required String email,
    required String password,
  }) async {
    await _writeSecureData(
      _credentialsKey,
      jsonEncode({'email': email, 'password': password}),
    );
    await _removeLegacyCredentials();
  }

  StoredCredentials _decodeCredentials(String serializedCredentials) {
    final decoded = jsonDecode(serializedCredentials);
    if (decoded is! Map ||
        decoded['email'] is! String ||
        decoded['password'] is! String) {
      throw const FormatException('Stored credentials are invalid.');
    }

    return StoredCredentials(
      email: decoded['email'] as String,
      password: decoded['password'] as String,
    );
  }

  Future<void> _removeLegacyCredentials() async {
    final preferences = await SharedPreferences.getInstance();
    if (preferences.containsKey(_credentialsKey)) {
      final removed = await preferences.remove(_credentialsKey);
      if (!removed) {
        throw StateError('Could not remove plaintext credentials.');
      }
    }
  }
}

final credentialStore = CredentialStore();
