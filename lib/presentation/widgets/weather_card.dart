import 'package:flutter/material.dart';
import 'package:weather_app/data/model/current_weather.dart';
import 'package:weather_app/utils/weather_helper.dart';

class WeatherCard extends StatelessWidget {
  final CurrentWeather weather;

  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.white,
            Colors.grey.shade50,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          WeatherIconWidget(weatherCode: weather.weatherCode),
          const SizedBox(height: 20),
          Text(
            WeatherHelpers.getWeatherDescription(weather.weatherCode),
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Colors.grey.shade800,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.location_on,
                size: 18,
                color: Colors.grey.shade600,
              ),
              const SizedBox(width: 4),
              Text(
                weather.cityName,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          TemperatureDisplay(temperature: weather.temperature),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(20),
            ),
            child: WeatherDetails(
              windSpeed: weather.windSpeed,
              time: weather.time,
            ),
          ),
        ],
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
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            WeatherHelpers.getWeatherColor(weatherCode).withOpacity(0.3),
            WeatherHelpers.getWeatherColor(weatherCode).withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
        border: Border.all(
          color: WeatherHelpers.getWeatherColor(weatherCode).withOpacity(0.5),
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: WeatherHelpers.getWeatherColor(weatherCode).withOpacity(0.3),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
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
            fontSize: 80,
            fontWeight: FontWeight.w900,
            color: Colors.grey.shade900,
            height: 1.0,
          ),
        ),
        const SizedBox(width: 4),
        Container(
          margin: const EdgeInsets.only(top: 8),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            "°C",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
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
          value: "${windSpeed.toStringAsFixed(1)} km/h",
        ),
        Container(
          width: 1,
          height: 50,
          color: Colors.grey.shade300,
        ),
        WeatherDetailItem(
          icon: Icons.schedule,
          label: "Mise à jour",
          value: time.substring(11, 16),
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
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: Colors.blue.shade600,
            size: 28,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade500,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.grey.shade800,
          ),
        ),
      ],
    );
  }
}