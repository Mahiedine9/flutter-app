import 'package:json_annotation/json_annotation.dart';
import 'package:weather_app/data/model/daily_weather_item.dart';
import 'current_weather.dart';

part 'daily_weather.g.dart';


@JsonSerializable(explicitToJson: true)
class DailyWeather {
  final List<DailyWeatherItem> weathers;

  DailyWeather({required this.weathers});

  factory DailyWeather.fromJson(Map<String, dynamic> json) {
    final daily = json['daily'];
    final times = List<String>.from(daily['time']);
    final maxTemps = List<double>.from(daily['temperature_2m_max']);
    final minTemps = List<double>.from(daily['temperature_2m_min']);
    final weatherCodes = List<int>.from(daily['weathercode']);

    List<DailyWeatherItem> list = [];
    for (int i = 0; i < times.length; i++) {
      list.add(DailyWeatherItem(
        date: times[i],
        maxTemp: maxTemps[i],
        minTemp: minTemps[i],
        weatherCode: weatherCodes[i],
      ));
    }

    return DailyWeather(weathers: list);
  }

  Map<String, dynamic> toJson() => {
        'weathers': weathers.map((w) => w.toJson()).toList(),
      };
}
  

