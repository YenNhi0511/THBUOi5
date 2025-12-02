import 'package:flutter_test/flutter_test.dart';
import 'package:thoitiet/providers/weather_provider.dart';
import 'package:thoitiet/models/weather_data.dart';

void main() {
  group('WeatherProvider Tests', () {
    late WeatherProvider provider;

    setUp(() {
      provider = WeatherProvider();
    });

    test('initial state should be correct', () {
      expect(provider.state, WeatherState.initial);
      expect(provider.weatherData, isNull);
      expect(provider.errorMessage, isNull);
      expect(provider.isLoading, isFalse);
      expect(provider.hasData, isFalse);
      expect(provider.hasError, isFalse);
    });

    test('should parse error messages correctly', () {
      // Test through fetchWeather with empty city
      provider.fetchWeather('');

      expect(provider.state, WeatherState.error);
      expect(provider.errorMessage, 'Vui lòng nhập tên thành phố');
    });

    test('clearData should reset all data', () {
      // First set some data
      provider.fetchWeather('Hanoi');

      // Then clear
      provider.clearData();

      expect(provider.state, WeatherState.initial);
      expect(provider.weatherData, isNull);
      expect(provider.errorMessage, isNull);
      expect(provider.currentCity, isNull);
    });

    test('loading state should be set when fetching weather', () async {
      // Start fetching
      final future = provider.fetchWeather('Tokyo');

      // Check if loading
      expect(provider.state, WeatherState.loading);
      expect(provider.isLoading, isTrue);

      // Wait for completion
      await future;
    });

    test('error message parsing should work correctly', () {
      // Test different error scenarios by setting state directly
      provider.fetchWeather('').then((_) {
        expect(provider.errorMessage, contains('Vui lòng nhập'));
      });
    });
  });

  group('WeatherState enum Tests', () {
    test('should have correct enum values', () {
      expect(WeatherState.values.length, 4);
      expect(WeatherState.values, contains(WeatherState.initial));
      expect(WeatherState.values, contains(WeatherState.loading));
      expect(WeatherState.values, contains(WeatherState.loaded));
      expect(WeatherState.values, contains(WeatherState.error));
    });
  });
}
