import 'package:flutter/material.dart';
import 'package:weather_app/data/model/daily_weather.dart';
import 'package:weather_app/presentation/widgets/weather_card_item.dart';

class DailyWeatherWidget extends StatelessWidget {
  final DailyWeather dailyWeather;

  const DailyWeatherWidget({
    super.key,
    required this.dailyWeather,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: List.generate(
              dailyWeather.weathers.length,
              (index) => WeatherCardItem(
                weather: dailyWeather.weathers[index],
              ),
            ),
          ),
        ),
      ),
    );
  }
}