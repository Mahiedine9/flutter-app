# Weather App

A simple Flutter application demonstrating BLoC architecture implementation.

## Author

Mahiedine Ferdjoukh

## Overview

Weather App is a lightweight mobile weather application built with Flutter that showcases the practical implementation of the BLoC (Business Logic Component) architectural pattern. The app fetches real-time weather data and displays current weather conditions along with a 5-day forecast.

## Features

- Real-time weather data retrieval using device geolocation
- Current weather display with temperature and weather conditions
- 5-day weather forecast with daily high/low temperatures
- Progressive data loading (current weather first, then forecast)
- Responsive UI with gradient backgrounds and smooth animations
- Error handling and user feedback via snackbars
- Cross-platform support (iOS, Android, Web, Windows, macOS, Linux)

## Architecture

The app implements the BLoC pattern with the following layers:

- Presentation Layer: Widgets and UI components that respond to BLoC state changes
- Logic Layer: BLoC classes managing business logic and state management
- Data Layer: Repository pattern for data access and API integration
- Model Layer: Data models for weather information

### Key Components

- WeatherBloc: Manages weather data fetching and state emission
- WeatherState: Represents the state of weather data (Loading, Loaded, Error)
- WeatherEvent: User actions that trigger BLoC operations
- IWeatherRepository: Abstract repository for weather data
- WeatherRepositoryImpl: Concrete implementation using Open-Meteo API

## Getting Started

### Prerequisites

- Flutter SDK 3.9.2 or higher
- A device with GPS capabilities or emulator with location simulation

### Installation

1. Clone or download the project:
   cd flutter-app

2. Install dependencies:
   flutter pub get

3. Run the application:
   flutter run

## API Integration

The app uses the free Open-Meteo API for weather data:

- Endpoint: https://api.open-meteo.com/v1/forecast
- No API key required
- Returns current weather and 5-day forecast based on latitude/longitude

## Project Structure

lib/
  main.dart                          # App entry point
  data/
    model/                          # Data models (CurrentWeather, DailyWeather)
    repositories/                   # Repository interfaces and implementations
  logic/
    bloc/                           # BLoC classes and state management
  presentation/
    screens/                        # Application screens
    widgets/                        # Reusable UI components
  utils/                           # Helper functions and utilities
  di/                              # Dependency injection setup

## Dependencies

- flutter_bloc: State management
- geolocator: Geolocation services
- http: HTTP client for API calls
- json_annotation: JSON serialization
- get_it: Service locator for dependency injection

## Permissions

The app requires the following permissions:

- Location: Used to fetch weather data for the user's current location

Grant these permissions when prompted by the app.

## Usage

1. Launch the app
2. Allow location access when requested
3. The app automatically fetches current weather for your location
4. Scroll horizontally to view the 5-day forecast
5. Tap the refresh button (floating action button) to manually update weather data


## License

This project is provided for educational purposes.


