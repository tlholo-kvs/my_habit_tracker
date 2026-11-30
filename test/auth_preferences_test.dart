import 'package:flutter_test/flutter_test.dart';
import 'package:my_habit_tracker/shared_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('returns null when no account has been registered', () async {
    expect(await AuthPreferences.loadCredentials(), isNull);
  });

  test('saves and loads registered credentials', () async {
    final saved = await AuthPreferences.saveCredentials(
      email: 'person@example.com',
      password: 'passphrase',
    );

    expect(saved, isTrue);
    expect(
      await AuthPreferences.loadCredentials(),
      isA<StoredCredentials>()
          .having(
            (credentials) => credentials.email,
            'email',
            'person@example.com',
          )
          .having(
            (credentials) => credentials.password,
            'password',
            'passphrase',
          ),
    );
  });
}
