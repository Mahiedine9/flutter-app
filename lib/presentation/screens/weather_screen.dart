import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/logic/bloc/weather_bloc.dart';
import 'package:weather_app/logic/bloc/weather_state.dart';
import 'package:weather_app/logic/bloc/weather_event.dart';
import 'package:weather_app/presentation/widgets/error_card.dart';
import 'package:weather_app/presentation/widgets/weather_card.dart';
import 'package:weather_app/presentation/widgets/weather_widgets.dart';
import 'package:weather_app/presentation/widgets/daily_weather.dart';
import 'package:weather_app/data/model/current_weather.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<WeatherBloc, WeatherState>(
      listener: (context, state) {
        if (state is WeatherError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        Widget content;

        if (state is WeatherLoading || state is WeatherInitial) {
          content = const Center(
            child: CircularProgressIndicator(color: Colors.white),
          );
        } else if (state is WeatherError) {
          content = ErrorCard(error: state.message);
        } else if (state is WeatherLoaded) {
          final CurrentWeather weather = state.weather;
          content = SingleChildScrollView(
            child: Column(
              children: [
                WeatherCard(weather: weather),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Prévisions sur 5 jours",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                if (state.daily != null) DailyWeatherWidget(dailyWeather: state.daily!),
                const SizedBox(height: 20),
              ],
            ),
          );
        } else {
          content = const Center(
            child: Text(
              "Pas encore de données",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          );
        }

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.blue.shade400,
                  Colors.blue.shade700,
                ],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  const WeatherHeader(),
                  Expanded(
                    child: content,
                  ),
                ],
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => context.read<WeatherBloc>().add(FetchCurrentWeather()),
            backgroundColor: Colors.white,
            child: const Icon(Icons.refresh, color: Colors.blue),
          ),
        );
      },
    );
  }
}
