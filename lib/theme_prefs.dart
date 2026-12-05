import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemePrefs {
  static const _storage = FlutterSecureStorage();
  static const _key = 'app_theme_mode';

  /// Saves 'dark' or 'light' into Android Keystore-backed secure storage
  static Future<void> saveThemeMode(bool isDark) async {
    await _storage.write(
      key: _key,
      value: isDark ? 'dark' : 'light',
    );
  }

  /// Loads the saved theme preference (defaults to false / light mode if none saved)
  static Future<bool> loadThemeMode() async {
    final value = await _storage.read(key: _key);
    return value == 'dark';
  }
}