import 'package:flutter/material.dart';

class WeatherHelpers {
  static IconData getWeatherIcon(int code) {
    switch (code) {
      case 0:
        return Icons.wb_sunny;
      case 1:
      case 2:
      case 3:
        return Icons.wb_cloudy;
      case 45:
      case 48:
        return Icons.cloud;
      case 51:
      case 53:
      case 55:
      case 61:
      case 63:
      case 65:
      case 80:
      case 81:
      case 82:
        return Icons.water_drop;
      case 71:
      case 73:
      case 75:
      case 77:
        return Icons.ac_unit;
      case 95:
      case 96:
      case 99:
        return Icons.thunderstorm;
      default:
        return Icons.help_outline;
    }
  }

  static String getWeatherDescription(int code) {
    switch (code) {
      case 0:
        return "Ciel dégagé";
      case 1:
      case 2:
      case 3:
        return "Nuageux";
      case 45:
      case 48:
        return "Brouillard";
      case 51:
      case 53:
      case 55:
        return "Bruine";
      case 61:
      case 63:
      case 65:
        return "Pluie";
      case 71:
      case 73:
      case 75:
        return "Neige";
      case 80:
      case 81:
      case 82:
        return "Averses";
      case 95:
      case 96:
      case 99:
        return "Orage";
      default:
        return "Inconnu";
    }
  }

  static Color getWeatherColor(int code) {
    switch (code) {
      case 0:
        return Colors.orange;
      case 1:
      case 2:
      case 3:
        return Colors.grey;
      case 51:
      case 53:
      case 55:
      case 61:
      case 63:
      case 65:
      case 80:
      case 81:
      case 82:
        return Colors.blue;
      case 71:
      case 73:
      case 75:
      case 77:
        return Colors.lightBlue;
      case 95:
      case 96:
      case 99:
        return Colors.deepPurple;
      default:
        return Colors.grey;
    }
  }

  static String getDayOfWeek(int weekday) {
    switch (weekday) {
      case 1:
        return "Lun";
      case 2:
        return "Mar";
      case 3:
        return "Mer";
      case 4:
        return "Jeu";
      case 5:
        return "Ven";
      case 6:
        return "Sam";
      case 7:
        return "Dim";
      default:
        return "";
    }
  }
}