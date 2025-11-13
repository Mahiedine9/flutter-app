import 'package:json_annotation/json_annotation.dart';

part 'daily_weather_item.g.dart';

@JsonSerializable()
class DailyWeatherItem {
  final String date;
  @JsonKey(name: 'temperature_2m_max')
  final double maxTemp;
  @JsonKey(name: 'temperature_2m_min')
  final double minTemp;
  @JsonKey(name: 'weathercode')
  final int weatherCode;

  DailyWeatherItem({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherCode,
  });

  factory DailyWeatherItem.fromJson(Map<String, dynamic> json) =>
      _$DailyWeatherItemFromJson(json);

  Map<String, dynamic> toJson() => _$DailyWeatherItemToJson(this);
}
