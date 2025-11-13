// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_weather_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DailyWeatherItem _$DailyWeatherItemFromJson(Map<String, dynamic> json) =>
    DailyWeatherItem(
      date: json['date'] as String,
      maxTemp: (json['temperature_2m_max'] as num).toDouble(),
      minTemp: (json['temperature_2m_min'] as num).toDouble(),
      weatherCode: (json['weathercode'] as num).toInt(),
    );

Map<String, dynamic> _$DailyWeatherItemToJson(DailyWeatherItem instance) =>
    <String, dynamic>{
      'date': instance.date,
      'temperature_2m_max': instance.maxTemp,
      'temperature_2m_min': instance.minTemp,
      'weathercode': instance.weatherCode,
    };
