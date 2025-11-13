import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/data/repositories/i_weather_repository.dart';
import 'package:weather_app/logic/bloc/weather_event.dart';
import 'package:weather_app/logic/bloc/weather_state.dart';
import 'package:weather_app/data/model/daily_weather.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final IWeatherRepository weatherRepository;

  WeatherBloc({required this.weatherRepository})
      : super(WeatherInitial()) {
    on<FetchCurrentWeather>(_onFetchCurrentWeather);
  }

  Future<Position> _getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("Le service de localisation est désactivé.");
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception("Permission refusée");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception(
          "Permission refusée définitivement. Activez-la dans les paramètres.");
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  Future<void> _onFetchCurrentWeather(
      FetchCurrentWeather event, Emitter<WeatherState> emit) async {
    emit(WeatherLoading());
    try {
      final position = await _getCurrentPosition();
      final weather = await weatherRepository.fetchCurrentWeather(position.latitude, position.longitude);
      emit(WeatherLoaded(weather));
      try {
        final DailyWeather daily = await weatherRepository.fetch5DayForecast(position.latitude, position.longitude);
        emit(WeatherLoaded(weather, daily: daily));
      } catch (_) {
      }
    } catch (e) {
      emit(WeatherError("Failed to fetch weather data"));
    }
  }

}