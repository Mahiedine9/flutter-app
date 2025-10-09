import 'package:flutter/material.dart';
import 'package:weather_app/widgets/input_widget.dart';
import '../model/current_weather.dart';
import '../services/weather_service.dart';
import '../widgets/weather_widgets.dart';
import 'package:geolocator/geolocator.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  CurrentWeather? _weather;
  bool _isLoading = false;
  String? _error;
  late TextEditingController longitudeController;
  late TextEditingController latitudeController;
  final _formKey = GlobalKey<FormState>();


  @override
  void initState() {
    super.initState();
    longitudeController = TextEditingController();
    latitudeController = TextEditingController();
    _loadWeather();
  }

  @override
  void dispose() {
    longitudeController.dispose();
    latitudeController.dispose();
    super.dispose();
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

  Future<void> _loadWeather() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final position = await _getCurrentPosition();
      final lat = position.latitude;
      final lon = position.longitude;
      final weather = await WeatherService.fetchCurrentWeather(lat, lon);
      setState(() {
        _weather = weather;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _loadWeatherWithCoordinates(double lat, double lon) async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final weather = await WeatherService.fetchCurrentWeather(lat, lon);
      setState(() {
        _weather = weather;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
                child: _buildContent(),
              ),
            ],
          ),
        ),
      ),
      
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.refresh),
        onPressed: () {
          _loadWeather();
          final snackBar = SnackBar(
            content: Text('Actualisation des données météo...'),
            duration: Duration(seconds: 2),
          );
          ScaffoldMessenger.of(context).showSnackBar(snackBar);
        },
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    if (_error != null) {
      return ErrorCard(error: _error!);
    }

    if (_weather != null) {
      return 
        Column(
          children: [
            WeatherCard(weather: _weather!),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: InputWidget(
                longitudeController: longitudeController,
                latitudeController: latitudeController,
                formKey: _formKey,
                onSubmit: (lat, lon) {
                  _loadWeatherWithCoordinates(lat, lon);
                },
              ),
            ),
          ],
        );
    }

    return const Center(
      child: Text(
        "Pas encore de données",
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }


  


}
  



