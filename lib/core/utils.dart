import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class TemperatureUtils {
  static double celsiusToFahrenheit(double celsius) {
    return (celsius * 9 / 5) + 32;
  }

  static double fahrenheitToCelsius(double fahrenheit) {
    return (fahrenheit - 32) * 5 / 9;
  }

  static String formatTemperature(double temp, {bool isFahrenheit = false}) {
    if (isFahrenheit) {
      temp = celsiusToFahrenheit(temp);
    }
    return '${temp.toStringAsFixed(0)}°';
  }
}

class SpeedUtils {
  static double msToKph(double ms) {
    return ms * 3.6;
  }

  static double mpsToMph(double mps) {
    return mps * 2.237;
  }

  static String formatSpeed(double mps, {bool isMph = false}) {
    final speed = isMph ? mpsToMph(mps) : msToKph(mps);
    final unit = isMph ? 'mph' : 'kph';
    return '${speed.toStringAsFixed(1)} $unit';
  }
}

class DistanceUtils {
  static String formatDistance(double km) {
    if (km < 1) {
      return '${(km * 1000).toStringAsFixed(0)} m';
    }
    return '${km.toStringAsFixed(1)} km';
  }
}

class TimeUtils {
  static String formatTime(int unixTimestamp) {
    final date = DateTime.fromMillisecondsSinceEpoch(unixTimestamp * 1000);
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  static String formatDate(DateTime date) {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}';
  }
}

class WeatherIconUtils {
  static IconData getWeatherIcon(int conditionCode) {
    // OpenWeatherMap condition codes
    // https://openweathermap.org/weather-conditions

    if (conditionCode >= 200 && conditionCode < 300) {
      return Icons.cloud_queue; // thunderstorm
    } else if (conditionCode >= 300 && conditionCode < 500) {
      return Icons.grain; // drizzle
    } else if (conditionCode >= 500 && conditionCode < 600) {
      return Icons.cloud_download; // rain
    } else if (conditionCode >= 600 && conditionCode < 700) {
      return Icons.ac_unit; // snow
    } else if (conditionCode >= 700 && conditionCode < 800) {
      return Icons.cloud; // mist
    } else if (conditionCode == 800) {
      return Icons.wb_sunny; // clear sky
    } else if (conditionCode > 800) {
      return Icons.wb_cloudy; // cloudy
    }
    return Icons.wb_sunny;
  }

  static String getWeatherDescription(String condition) {
    final descriptions = {
      'Thunderstorm': '⛈️',
      'Drizzle': '🌧️',
      'Rain': '🌧️',
      'Snow': '❄️',
      'Mist': '🌫️',
      'Smoke': '💨',
      'Haze': '🌫️',
      'Dust': '🌪️',
      'Fog': '🌫️',
      'Sand': '🌪️',
      'Ash': '🌪️',
      'Squall': '💨',
      'Tornado': '🌪️',
      'Clear': '☀️',
      'Clouds': '☁️',
    };
    return descriptions[condition] ?? '🌤️';
  }
}

void debugLog(String message) {
  if (kDebugMode) {
    print('🔍 [DEBUG] $message');
  }
}

void debugError(String message, {StackTrace? stackTrace}) {
  if (kDebugMode) {
    print('❌ [ERROR] $message');
    if (stackTrace != null) {
      print(stackTrace);
    }
  }
}

void debugSuccess(String message) {
  if (kDebugMode) {
    print('✅ [SUCCESS] $message');
  }
}
