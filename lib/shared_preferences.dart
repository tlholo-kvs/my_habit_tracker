import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart' as preferences;

class StoredCredentials {
  const StoredCredentials({required this.email, required this.password});

  final String email;
  final String password;
}

class AuthPreferences {
  static const _credentialsKey = 'registered_credentials';

  static Future<StoredCredentials?> loadCredentials() async {
    final prefs = await preferences.SharedPreferences.getInstance();
    final serializedCredentials = prefs.getString(_credentialsKey);
    if (serializedCredentials == null) {
      return null;
    }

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

  static Future<bool> saveCredentials({
    required String email,
    required String password,
  }) async {
    final prefs = await preferences.SharedPreferences.getInstance();
    return prefs.setString(
      _credentialsKey,
      jsonEncode({'email': email, 'password': password}),
    );
  }
}
