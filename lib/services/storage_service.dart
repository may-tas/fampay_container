import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static SharedPreferences? _prefs;

  // Initialize the service
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // Get SharedPreferences instance
  static SharedPreferences get instance {
    if (_prefs == null) {
      throw Exception(
        'StorageService not initialized. Call StorageService.init() first.',
      );
    }
    return _prefs!;
  }

  // String operations
  static Future<bool> setString(String key, String value) async {
    await init();
    return instance.setString(key, value);
  }

  static String? getString(String key, {String? defaultValue}) {
    return instance.getString(key) ?? defaultValue;
  }

  // List operations
  static Future<bool> setStringList(String key, List<String> value) async {
    await init();
    return instance.setStringList(key, value);
  }

  static List<String>? getStringList(String key) {
    return instance.getStringList(key);
  }

  // Boolean operations
  static Future<bool> setBool(String key, bool value) async {
    await init();
    return instance.setBool(key, value);
  }

  static bool getBool(String key, {bool defaultValue = false}) {
    return instance.getBool(key) ?? defaultValue;
  }

  // Integer operations
  static Future<bool> setInt(String key, int value) async {
    await init();
    return instance.setInt(key, value);
  }

  static int getInt(String key, {int defaultValue = 0}) {
    return instance.getInt(key) ?? defaultValue;
  }

  // Remove operations
  static Future<bool> remove(String key) async {
    await init();
    return instance.remove(key);
  }

  // Clear all data
  static Future<bool> clear() async {
    await init();
    return instance.clear();
  }

  // Check if key exists
  static bool containsKey(String key) {
    return instance.containsKey(key);
  }

  // Get all keys
  static Set<String> getKeys() {
    return instance.getKeys();
  }
}
