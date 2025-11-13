import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceServices {
  static late final SharedPreferences _prefs;

  // Call this method once during app startup (e.g., in main())
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> clearAll() async {
    try {
      await _prefs.clear();
    } catch (e) {
      rethrow;
    }
  }

  static Future<void> saveData(String key, String value) async {
    try {
      await _prefs.setString(key, value);
    } catch (e) {
      rethrow;
    }
  }

  static String? getValue(String key) {
    try {
      return _prefs.getString(key);
    } catch (e) {
      rethrow;
    }
  }
}
