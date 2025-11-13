import 'package:get_it/get_it.dart';
import 'package:weather_app/data/repositories/i_weather_repository.dart';
import 'package:weather_app/data/repositories/weather_repository_impl.dart';
import 'package:weather_app/logic/bloc/weather_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<IWeatherRepository>(() => WeatherRepositoryImpl());
  sl.registerLazySingleton<WeatherBloc>(() => WeatherBloc(weatherRepository: sl()));
}