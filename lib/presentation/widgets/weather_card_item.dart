import 'package:flutter/material.dart';
import 'package:weather_app/data/model/daily_weather_item.dart';
import 'package:weather_app/utils/weather_helper.dart';

class WeatherCardItem extends StatelessWidget {
  final DailyWeatherItem weather;

  const WeatherCardItem({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    final DateTime date = DateTime.parse(weather.date);
    final String dayOfWeek = WeatherHelpers.getDayOfWeek(date.weekday);
    final IconData weatherIcon = WeatherHelpers.getWeatherIcon(weather.weatherCode);
    final Color weatherColor = WeatherHelpers.getWeatherColor(weather.weatherCode);

    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              dayOfWeek,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            Icon(
              weatherIcon,
              color: weatherColor,
              size: 40,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${weather.maxTemp.toStringAsFixed(0)}°',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  '${weather.minTemp.toStringAsFixed(0)}°',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}