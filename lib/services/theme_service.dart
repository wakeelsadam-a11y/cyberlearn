import 'package:shared_preferences/shared_preferences.dart';

class ThemeService {
  static const _key = 'is_dark_mode';

  static Future<bool> isDark() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }

  static Future<void> setDark(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }
}
