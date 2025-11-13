import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';

part 'current_weather.g.dart';

@JsonSerializable()
class CurrentWeather {
  final double temperature;
  
  @JsonKey(name: 'windspeed')
  final double windSpeed;
  
  @JsonKey(name: 'weathercode', defaultValue: 0)
  final int weatherCode;
  
  final String time;
  
  @JsonKey(defaultValue: "Ma Position")
  final String cityName;

  CurrentWeather({
    required this.temperature,
    required this.windSpeed,
    required this.weatherCode,
    required this.time,
    this.cityName = "Ma Position",
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) =>
      _$CurrentWeatherFromJson(json);

  Map<String, dynamic> toJson() => _$CurrentWeatherToJson(this);
}