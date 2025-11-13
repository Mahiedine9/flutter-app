import 'package:weather_app/data/model/current_weather.dart';
import 'package:weather_app/data/model/daily_weather.dart';

class WeatherState {}

class WeatherInitial extends WeatherState {}

class WeatherLoading extends WeatherState {}

class WeatherLoaded extends WeatherState {
  final CurrentWeather weather;
  final DailyWeather? daily;

  WeatherLoaded(this.weather, {this.daily});
}

class WeatherError extends WeatherState {
  final String message;

  WeatherError(this.message);
}