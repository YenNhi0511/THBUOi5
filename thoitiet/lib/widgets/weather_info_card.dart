import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:thoitiet/models/weather_data.dart';

class WeatherInfoCard extends StatelessWidget {
  final WeatherData weatherData;

  const WeatherInfoCard({super.key, required this.weatherData});

  IconData _getWeatherIcon(String weatherMain) {
    switch (weatherMain.toLowerCase()) {
      case 'clear':
      case 'trời quang':
        return Icons.wb_sunny;
      case 'clouds':
      case 'mây':
      case 'phần lớn quang đãng':
        return Icons.cloud;
      case 'rain':
      case 'mưa':
      case 'mưa nhẹ':
      case 'mưa vừa':
      case 'mưa nặng':
        return Icons.cloud_queue;
      case 'snow':
      case 'tuyết':
        return Icons.ac_unit;
      case 'thunderstorm':
      case 'giông bão':
        return Icons.flash_on;
      case 'mist':
      case 'smoke':
      case 'haze':
      case 'dust':
      case 'fog':
      case 'sand':
      case 'ash':
      case 'sương mù':
        return Icons.cloud;
      default:
        return Icons.cloud_queue;
    }
  }

  Color _getWeatherColor(String weatherMain) {
    switch (weatherMain.toLowerCase()) {
      case 'clear':
      case 'trời quang':
        return const Color(0xFFFFB84D);
      case 'clouds':
      case 'mây':
      case 'phần lớn quang đãng':
        return const Color(0xFFA0AEC0);
      case 'rain':
      case 'mưa':
      case 'mưa nhẹ':
      case 'mưa vừa':
      case 'mưa nặng':
        return const Color(0xFF4299E1);
      case 'snow':
      case 'tuyết':
        return const Color(0xFFCBD5E0);
      case 'thunderstorm':
      case 'giông bão':
        return const Color(0xFF4C51BF);
      default:
        return const Color(0xFF718096);
    }
  }

  @override
  Widget build(BuildContext context) {
    final iconColor = _getWeatherColor(weatherData.main);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Main Weather Card - Glassmorphism
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.3),
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  // City Name
                  Text(
                    weatherData.cityName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Weather Icon + Temperature
                  Icon(
                    _getWeatherIcon(weatherData.main),
                    size: 80,
                    color: iconColor,
                  ),
                  const SizedBox(height: 20),

                  // Temperature
                  Text(
                    '${weatherData.temperature.toStringAsFixed(1)}°',
                    style: const TextStyle(
                      fontSize: 72,
                      fontWeight: FontWeight.w200,
                      color: Colors.white,
                      letterSpacing: -2,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Description
                  Text(
                    weatherData.main,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.9),
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Feels Like
                  Text(
                    'Cảm giác như ${weatherData.feelsLike.toStringAsFixed(1)}°C',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),

        // Weather Details Grid
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          children: [
            _buildWeatherDetailCard(
              icon: Icons.opacity,
              label: 'Độ Ẩm',
              value: '${weatherData.humidity}%',
              color: const Color(0xFF4299E1),
            ),
            _buildWeatherDetailCard(
              icon: Icons.air,
              label: 'Gió',
              value: '${weatherData.windSpeed.toStringAsFixed(1)} m/s',
              color: const Color(0xFF9F7AEA),
            ),
            _buildWeatherDetailCard(
              icon: Icons.speed,
              label: 'Áp Suất',
              value: '${weatherData.pressure} hPa',
              color: const Color(0xFFF687B3),
            ),
            _buildWeatherDetailCard(
              icon: Icons.thermostat,
              label: 'Cảm Giác',
              value: '${weatherData.feelsLike.toStringAsFixed(1)}°C',
              color: const Color(0xFFED8936),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWeatherDetailCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            border: Border.all(color: color.withValues(alpha: 0.3), width: 1.5),
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 32, color: color),
              const SizedBox(height: 12),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.7),
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
