import 'package:flutter/material.dart';
import 'package:weather_app/utils/weather_helper.dart';
import '../model/current_weather.dart';

class WeatherHeader extends StatelessWidget {
  const WeatherHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          const Icon(Icons.cloud, color: Colors.white, size: 32),
          const SizedBox(width: 12),
          const Text(
            "Ma Météo",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class ErrorCard extends StatelessWidget {
  final String error;

  const ErrorCard({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 64),
            const SizedBox(height: 16),
            Text(
              "Oups ! Une erreur",
              style: TextStyle(
                color: Colors.red.shade900,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.red.shade700),
            ),
          ],
        ),
      ),
    );
  }
}

class WeatherCard extends StatelessWidget {
  final CurrentWeather weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    final WeatherIcon = WeatherHelpers.getWeatherIcon(weather.weatherCode);
    return Center(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(WeatherIcon, size: 80, color: Colors.blue),
            const SizedBox(height: 16),
            Text(
              WeatherHelpers.getWeatherDescription(weather.weatherCode),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              weather.cityName,
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 24),
            TemperatureDisplay(temperature: weather.temperature),
            const SizedBox(height: 24),
            WeatherDetails(
              windSpeed: weather.windSpeed,
              time: weather.time,
            ),
          ],
        ),
      ),
    );
  }
}

class WeatherIconWidget extends StatelessWidget {
  final int weatherCode;

  const WeatherIconWidget({super.key, required this.weatherCode});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: WeatherHelpers.getWeatherColor(weatherCode).withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        WeatherHelpers.getWeatherIcon(weatherCode),
        size: 80,
        color: WeatherHelpers.getWeatherColor(weatherCode),
      ),
    );
  }
}

class TemperatureDisplay extends StatelessWidget {
  final double temperature;

  const TemperatureDisplay({super.key, required this.temperature});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          temperature.toStringAsFixed(1),
          style: TextStyle(
            fontSize: 72,
            fontWeight: FontWeight.bold,
            color: Colors.grey.shade900,
          ),
        ),
        Text(
          "°C",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w300,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}

class WeatherDetails extends StatelessWidget {
  final double windSpeed;
  final String time;

  const WeatherDetails({
    super.key,
    required this.windSpeed,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        WeatherDetailItem(
          icon: Icons.air,
          label: "Vent",
          value: "$windSpeed km/h",
        ),
        WeatherDetailItem(
          icon: Icons.schedule,
          label: "Mise à jour",
          value: time,
        ),
      ],
    );
  }
}

class WeatherDetailItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const WeatherDetailItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 28),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade800,
          ),
        ),
      ],
    );
  }
}