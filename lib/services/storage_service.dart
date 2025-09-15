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

  // List operations
  static Future<bool> setStringList(String key, List<String> value) async {
    await init();
    return instance.setStringList(key, value);
  }

  static List<String>? getStringList(String key) {
    return instance.getStringList(key);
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
}
