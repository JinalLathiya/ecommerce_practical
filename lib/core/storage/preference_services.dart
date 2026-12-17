
import 'package:shared_preferences/shared_preferences.dart';

class PreferenceService {
  static late SharedPreferences _prefs;

  // Initialize SharedPreferences
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Save String
  static Future<void> saveString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  // Get String
  static String? getString(String key) {
    return _prefs.getString(key);
  }

  // Save Boolean
  static Future<void> saveBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  // Get Boolean
  static bool getBool(String key) {
    return _prefs.getBool(key) ?? false;
  }

  // Remove Data
  static Future<void> remove(String key) async {
    await _prefs.remove(key);
  }

  // Clear All Data
  static Future<void> clear() async {
    await _prefs.clear();
  }
}
