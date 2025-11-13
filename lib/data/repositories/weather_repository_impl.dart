import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weather_app/data/model/current_weather.dart';
import 'package:weather_app/data/model/daily_weather.dart';
import 'package:weather_app/data/repositories/i_weather_repository.dart';

class WeatherRepositoryImpl implements IWeatherRepository {
  @override
  Future<CurrentWeather> fetchCurrentWeather(double lat, double lon) async {
    final url = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current_weather=true&timezone=auto');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final res = CurrentWeather.fromJson(json['current_weather']);
      return res;
    } else {
      throw Exception('Failed to load weather');
    }
  }

  @override
  Future<DailyWeather> fetch5DayForecast(double lat, double lon) async {
    final url = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&daily=temperature_2m_max,temperature_2m_min,weathercode&timezone=auto');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final daily = DailyWeather.fromJson(json);
      return daily;
    } else {
      throw Exception('Failed to load daily forecast');
    }
  }
}
