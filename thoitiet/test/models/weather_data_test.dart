import 'package:flutter_test/flutter_test.dart';
import 'package:thoitiet/models/weather_data.dart';

void main() {
  group('WeatherData Model Tests', () {
    test('should create WeatherData from JSON correctly', () {
      // Arrange
      final json = {
        'data': {
          'values': {
            'temperature': 25.5,
            'temperatureApparent': 27.0,
            'humidity': 80,
            'weatherCode': 1000,
            'windSpeed': 5.5,
            'pressureSurfaceLevel': 1013,
          },
        },
      };

      // Act
      final weatherData = WeatherData.fromJson(json, 'Hanoi');

      // Assert
      expect(weatherData.cityName, 'Hanoi');
      expect(weatherData.temperature, 25.5);
      expect(weatherData.feelsLike, 27.0);
      expect(weatherData.humidity, 80);
      expect(weatherData.windSpeed, 5.5);
      expect(weatherData.pressure, 1013);
    });

    test('should handle missing values gracefully', () {
      // Arrange
      final json = {
        'data': {
          'values': {'temperature': 20.0},
        },
      };

      // Act
      final weatherData = WeatherData.fromJson(json, 'Test City');

      // Assert
      expect(weatherData.cityName, 'Test City');
      expect(weatherData.temperature, 20.0);
      expect(weatherData.feelsLike, 0.0);
      expect(weatherData.humidity, 0);
      expect(weatherData.windSpeed, 0.0);
      expect(weatherData.pressure, 0);
    });

    test('should create WeatherData with correct properties', () {
      // Arrange & Act
      final weatherData = WeatherData(
        cityName: 'Tokyo',
        temperature: 30.0,
        feelsLike: 32.0,
        humidity: 65,
        description: 'Trời quang',
        main: 'Clear',
        windSpeed: 3.5,
        pressure: 1010,
      );

      // Assert
      expect(weatherData.cityName, 'Tokyo');
      expect(weatherData.temperature, 30.0);
      expect(weatherData.feelsLike, 32.0);
      expect(weatherData.humidity, 65);
      expect(weatherData.description, 'Trời quang');
      expect(weatherData.main, 'Clear');
      expect(weatherData.windSpeed, 3.5);
      expect(weatherData.pressure, 1010);
    });

    test('should convert temperature correctly', () {
      // Arrange
      final weatherData = WeatherData(
        cityName: 'Paris',
        temperature: 25.0,
        feelsLike: 26.5,
        humidity: 70,
        description: 'Nhiều mây',
        main: 'Clouds',
        windSpeed: 4.0,
        pressure: 1015,
      );

      // Assert
      expect(weatherData.temperature, isA<double>());
      expect(weatherData.temperature, greaterThanOrEqualTo(-50));
      expect(weatherData.temperature, lessThanOrEqualTo(60));
    });
  });
}
