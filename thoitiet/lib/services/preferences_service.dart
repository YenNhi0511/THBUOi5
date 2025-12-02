import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String _lastCityKey = 'last_city';

  // Lưu tên thành phố cuối cùng
  static Future<void> saveLastCity(String cityName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastCityKey, cityName);
  }

  // Lấy tên thành phố cuối cùng
  static Future<String?> getLastCity() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastCityKey);
  }

  // Xóa tên thành phố
  static Future<void> clearLastCity() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_lastCityKey);
  }
}
