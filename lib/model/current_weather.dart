
class CurrentWeather {
  final double temperature;
  final double windSpeed;
  final int weatherCode;
  final String time;
  final String cityName;

  CurrentWeather({
    required this.temperature,
    required this.windSpeed,
    required this.weatherCode,
    required this.time,
    this.cityName = "Ma Position",
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'temperature': num temp,
        'windspeed': num wind,
        'weathercode': int code,
        'time': String time
      } => CurrentWeather(
        temperature: temp.toDouble(),
        windSpeed: wind.toDouble(),
        weatherCode: code,
        time: time,
      ),
      _ => throw const FormatException('JSON invalide pour CurrentWeather'),
    };
  }
  }

