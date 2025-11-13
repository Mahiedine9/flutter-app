import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/logic/bloc/weather_bloc.dart';
import 'package:weather_app/logic/bloc/weather_event.dart';
import 'package:weather_app/data/repositories/weather_repository_impl.dart';
import 'package:weather_app/presentation/screens/weather_screen.dart';
import 'package:weather_app/di/di.dart';

void main() async {
  await initDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final weatherRepository = WeatherRepositoryImpl();

    return RepositoryProvider.value(
      value: weatherRepository,
      child: BlocProvider(
        create: (_) => WeatherBloc(weatherRepository: weatherRepository)
          ..add(FetchCurrentWeather()),
        child: MaterialApp(
          title: 'Ma Météo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home: const WeatherScreen(),
        ),
      ),
    );
  }
}