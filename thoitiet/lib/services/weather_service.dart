import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:thoitiet/models/weather_data.dart';

class WeatherService {
  // API Key từ Tomorrow.io
  // Tài khoản: https://app.tomorrow.io/home
  static const String _apiKey = 'UfwkfEFgUeLwmGe6N8fQQGrvM8g0vwJS';
  static const String _baseUrl = 'https://api.tomorrow.io/v4/weather/realtime';

  static Future<WeatherData> getWeatherByCity(String cityName) async {
    try {
      // Gọi Geocoding API để lấy tọa độ từ tên thành phố
      final geoUrl =
          'https://geocoding-api.open-meteo.com/v1/search?name=$cityName&count=1&language=en&format=json';

      final geoResponse = await http
          .get(Uri.parse(geoUrl))
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw Exception('Timeout - Kết nối mạng quá lâu');
            },
          );

      if (geoResponse.statusCode != 200) {
        throw Exception('Không tìm thấy thành phố: $cityName');
      }

      final geoData = json.decode(geoResponse.body);
      final results = geoData['results'] as List?;

      if (results == null || results.isEmpty) {
        throw Exception('Không tìm thấy thành phố: $cityName');
      }

      final location = results[0];
      final latitude = location['latitude'];
      final longitude = location['longitude'];
      final cityDisplayName =
          '${location['name']}, ${location['country'] ?? ''}';

      // Gọi Tomorrow.io API với tọa độ
      final weatherUrl =
          '$_baseUrl?location=$latitude,$longitude&apikey=$_apiKey&units=metric';

      final weatherResponse = await http
          .get(Uri.parse(weatherUrl))
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw Exception('Timeout - Kết nối mạng quá lâu');
            },
          );

      if (weatherResponse.statusCode == 200) {
        final jsonData = json.decode(weatherResponse.body);
        return WeatherData.fromJson(jsonData, cityDisplayName);
      } else if (weatherResponse.statusCode == 401) {
        throw Exception('API Key không hợp lệ');
      } else if (weatherResponse.statusCode == 429) {
        throw Exception('Vượt quá giới hạn API - Vui lòng thử lại sau');
      } else {
        throw Exception('Lỗi API: ${weatherResponse.statusCode}');
      }
    } on http.ClientException catch (e) {
      throw Exception('Lỗi kết nối: ${e.message}');
    } catch (e) {
      throw Exception('Lỗi: $e');
    }
  }
}
