class WeatherData {
  final String cityName;
  final double temperature;
  final double feelsLike;
  final int humidity;
  final String description;
  final String main;
  final double windSpeed;
  final int pressure;

  WeatherData({
    required this.cityName,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.description,
    required this.main,
    required this.windSpeed,
    required this.pressure,
  });

  factory WeatherData.fromJson(
    Map<String, dynamic> json, [
    String? overrideCityName,
  ]) {
    // Tomorrow.io response structure
    final data = json['data'] ?? {};
    final values = data['values'] ?? {};

    // Mapping weather codes từ Tomorrow.io sang mô tả
    final weatherCode = values['weatherCode'] ?? 0;
    final description = _getWeatherDescription(weatherCode);

    return WeatherData(
      cityName: overrideCityName ?? 'Unknown',
      temperature: (values['temperature'] ?? 0).toDouble(),
      feelsLike: (values['temperatureApparent'] ?? 0).toDouble(),
      humidity: values['humidity']?.toInt() ?? 0,
      description: description,
      main: description,
      windSpeed: (values['windSpeed'] ?? 0).toDouble(), // m/s
      pressure: values['pressureSurfaceLevel']?.toInt() ?? 0,
    );
  }

  // Mapping Tomorrow.io weather codes sang mô tả tiếng Việt
  static String _getWeatherDescription(int code) {
    switch (code) {
      case 0:
        return 'Trời quang';
      case 1000:
        return 'Trời quang';
      case 1100:
        return 'Phần lớn quang đãng';
      case 1101:
        return 'Phần lớn quang đãng';
      case 1102:
        return 'Phần lớn quang đãng';
      case 1001:
        return 'Mây';
      case 1201:
        return 'Mây nhiều';
      case 1202:
        return 'Mây nhiều';
      case 2000:
        return 'Sương mù';
      case 2100:
        return 'Sương mù nhẹ';
      case 4000:
        return 'Mưa nhẹ';
      case 4001:
        return 'Mưa vừa';
      case 4200:
        return 'Mưa nhẹ';
      case 4201:
        return 'Mưa vừa';
      case 4202:
        return 'Mưa nặng';
      case 5000:
        return 'Tuyết';
      case 5001:
        return 'Tuyết nhẹ';
      case 5100:
        return 'Tuyết nhẹ';
      case 5101:
        return 'Tuyết vừa';
      case 5102:
        return 'Tuyết nặng';
      case 6000:
        return 'Mưa tuyết';
      case 6001:
        return 'Mưa tuyết nhẹ';
      case 6200:
        return 'Mưa tuyết nhẹ';
      case 6201:
        return 'Mưa tuyết vừa';
      case 6202:
        return 'Mưa tuyết nặng';
      case 7000:
        return 'Mưa đá';
      case 7101:
        return 'Mưa đá nhẹ';
      case 7102:
        return 'Mưa đá';
      case 8000:
        return 'Giông bão';
      case 8100:
        return 'Giông bão nhẹ';
      case 8200:
        return 'Giông bão vừa';
      case 8201:
        return 'Giông bão vừa';
      default:
        return 'Không xác định';
    }
  }
}
