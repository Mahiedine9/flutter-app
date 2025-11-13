// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_weather.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyWeather _$DailyWeatherFromJson(Map<String, dynamic> json) => DailyWeather(
  weathers: (json['weathers'] as List<dynamic>)
      .map((e) => DailyWeatherItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DailyWeatherToJson(DailyWeather instance) =>
    <String, dynamic>{
      'weathers': instance.weathers.map((e) => e.toJson()).toList(),
    };
