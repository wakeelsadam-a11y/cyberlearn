import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const _key = 'favorite_tools';

  static Future<Set<String>> load() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_key) ?? []).toSet();
  }

  static Future<Set<String>> toggle(String toolName) async {
    final prefs = await SharedPreferences.getInstance();
    final set = (prefs.getStringList(_key) ?? []).toSet();
    if (set.contains(toolName)) {
      set.remove(toolName);
    } else {
      set.add(toolName);
    }
    await prefs.setStringList(_key, set.toList());
    return set;
  }
}
