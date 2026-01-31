import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesDatasource {
  Future<void> saveCurrentLanguage(String language) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("current_language", language);
  }

  Future<String?> getCurrentLanguage() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? lang = prefs.getString("current_language");

    return lang;
  }

  Future<void> saveTheme(String theme) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("theme", theme);
  }

  Future<String?> getTheme() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? theme = prefs.getString("theme");

    return theme;
  }

  Future<void> saveFont(String font) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("font", font);
  }

  Future<String?> getFont() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? font = prefs.getString("font");

    return font;
  }
}
