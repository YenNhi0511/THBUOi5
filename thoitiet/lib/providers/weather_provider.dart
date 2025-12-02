import 'package:flutter/foundation.dart';
import 'package:thoitiet/models/weather_data.dart';
import 'package:thoitiet/services/weather_service.dart';
import 'package:thoitiet/services/preferences_service.dart';

enum WeatherState { initial, loading, loaded, error }

class WeatherProvider with ChangeNotifier {
  WeatherData? _weatherData;
  WeatherState _state = WeatherState.initial;
  String? _errorMessage;
  String? _currentCity;

  WeatherData? get weatherData => _weatherData;
  WeatherState get state => _state;
  String? get errorMessage => _errorMessage;
  String? get currentCity => _currentCity;

  bool get isLoading => _state == WeatherState.loading;
  bool get hasData => _state == WeatherState.loaded && _weatherData != null;
  bool get hasError => _state == WeatherState.error;

  WeatherProvider() {
    _loadLastCity();
  }

  /// Load last searched city from SharedPreferences
  Future<void> _loadLastCity() async {
    try {
      final lastCity = await PreferencesService.getLastCity();
      if (lastCity != null && lastCity.isNotEmpty) {
        await fetchWeather(lastCity, saveToPrefs: false);
      }
    } catch (e) {
      debugPrint('Error loading last city: $e');
    }
  }

  /// Fetch weather data for a city
  Future<void> fetchWeather(String cityName, {bool saveToPrefs = true}) async {
    if (cityName.trim().isEmpty) {
      _state = WeatherState.error;
      _errorMessage = 'Vui lòng nhập tên thành phố';
      notifyListeners();
      return;
    }

    _state = WeatherState.loading;
    _errorMessage = null;
    _currentCity = cityName;
    notifyListeners();

    try {
      final weatherData = await WeatherService.getWeatherByCity(cityName);
      _weatherData = weatherData;
      _state = WeatherState.loaded;
      _errorMessage = null;

      // Save to SharedPreferences
      if (saveToPrefs) {
        await PreferencesService.saveLastCity(cityName);
      }

      notifyListeners();
    } catch (e) {
      _state = WeatherState.error;
      _errorMessage = _parseErrorMessage(e.toString());
      _weatherData = null;
      notifyListeners();
    }
  }

  /// Refresh current city weather
  Future<void> refreshWeather() async {
    if (_currentCity != null) {
      await fetchWeather(_currentCity!, saveToPrefs: false);
    }
  }

  /// Clear all data
  void clearData() {
    _weatherData = null;
    _state = WeatherState.initial;
    _errorMessage = null;
    _currentCity = null;
    PreferencesService.clearLastCity();
    notifyListeners();
  }

  /// Parse error message to user-friendly format
  String _parseErrorMessage(String error) {
    if (error.contains('Timeout')) {
      return 'Kết nối mạng quá lâu. Vui lòng thử lại.';
    } else if (error.contains('Không tìm thấy thành phố')) {
      return 'Không tìm thấy thành phố. Vui lòng kiểm tra lại tên thành phố.';
    } else if (error.contains('API Key')) {
      return 'Lỗi API Key. Vui lòng liên hệ quản trị viên.';
    } else if (error.contains('Vượt quá giới hạn')) {
      return 'Vượt quá giới hạn API. Vui lòng thử lại sau.';
    } else if (error.contains('Lỗi kết nối')) {
      return 'Không có kết nối internet. Vui lòng kiểm tra mạng.';
    } else {
      return 'Đã xảy ra lỗi. Vui lòng thử lại sau.';
    }
  }
}
