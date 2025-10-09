import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/current_weather.dart';



class WeatherService {

  static Future<CurrentWeather> fetchCurrentWeather(double lat, double lon) async {
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current_weather=true&timezone=auto'
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return CurrentWeather.fromJson(json['current_weather']);
    } else {
      throw Exception('Failed to load weather');
    }
  }
}