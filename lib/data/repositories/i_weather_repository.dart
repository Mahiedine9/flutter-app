import 'package:weather_app/data/model/current_weather.dart';
import 'package:weather_app/data/model/daily_weather.dart';

abstract class IWeatherRepository {
  Future<CurrentWeather> fetchCurrentWeather(double lat, double lon);
  Future<DailyWeather> fetch5DayForecast(double lat, double lon);
}