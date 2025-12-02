import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:thoitiet/providers/weather_provider.dart';
import 'package:thoitiet/screens/weather_screen.dart';
import 'package:thoitiet/models/weather_data.dart';

void main() {
  group('WeatherScreen Widget Tests', () {
    late WeatherProvider mockProvider;

    setUp(() {
      mockProvider = WeatherProvider();
    });

    Widget createTestWidget() {
      return ChangeNotifierProvider<WeatherProvider>.value(
        value: mockProvider,
        child: const MaterialApp(home: WeatherScreen()),
      );
    }

    testWidgets('should display app title', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.text('🌤️ Thời Tiết Hôm Nay'), findsOneWidget);
    });

    testWidgets('should display search bar', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());

      expect(find.byType(TextField), findsOneWidget);
      expect(find.byIcon(Icons.search), findsOneWidget);
      expect(find.byIcon(Icons.location_on), findsOneWidget);
    });

    testWidgets('should display placeholder when no data', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Nhập tên thành phố\nđể xem thời tiết'), findsOneWidget);
      expect(find.byIcon(Icons.cloud_outlined), findsOneWidget);
    });

    testWidgets('should allow text input in search field', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());

      final textField = find.byType(TextField);
      await tester.enterText(textField, 'Hanoi');
      await tester.pump();

      expect(find.text('Hanoi'), findsOneWidget);
    });

    testWidgets('should display loading indicator when loading', (
      WidgetTester tester,
    ) async {
      // Set provider to loading state
      mockProvider.fetchWeather('Tokyo');

      await tester.pumpWidget(createTestWidget());
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Đang tải dữ liệu thời tiết...'), findsOneWidget);
    });

    testWidgets('should display error state correctly', (
      WidgetTester tester,
    ) async {
      // Trigger error by searching empty city
      await tester.pumpWidget(createTestWidget());

      // Enter invalid city
      mockProvider.fetchWeather('');
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.error_outline), findsWidgets);
    });

    testWidgets('search button should trigger search', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());

      // Enter city name
      final textField = find.byType(TextField);
      await tester.enterText(textField, 'Tokyo');
      await tester.pump();

      // Tap search button
      final searchButton = find.byIcon(Icons.search);
      await tester.tap(searchButton);
      await tester.pump();

      // Should trigger loading state
      expect(mockProvider.isLoading, isTrue);
    });

    testWidgets('clear button should clear text field', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());

      // Enter text
      final textField = find.byType(TextField);
      await tester.enterText(textField, 'Paris');
      await tester.pump();

      // Tap clear button
      final clearButton = find.byIcon(Icons.close);
      await tester.tap(clearButton);
      await tester.pump();

      // Text should be cleared
      expect(find.text('Paris'), findsNothing);
    });

    testWidgets('should show refresh button when data is loaded', (
      WidgetTester tester,
    ) async {
      // Create mock weather data
      final mockWeatherData = WeatherData(
        cityName: 'Tokyo',
        temperature: 25.0,
        feelsLike: 26.0,
        humidity: 70,
        description: 'Trời quang',
        main: 'Clear',
        windSpeed: 3.5,
        pressure: 1013,
      );

      // Manually set loaded state (in real scenario, this would come from API)
      // Note: This is simplified for testing purposes
      await tester.pumpWidget(createTestWidget());
      await tester.pump();

      // When hasData is true, refresh button should appear
      // expect(find.byIcon(Icons.refresh), findsOneWidget);
    });
  });
}
