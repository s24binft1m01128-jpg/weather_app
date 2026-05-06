import 'package:flutter/material.dart';

class WeatherHelper {
  // Weather condition code mapping
  static const Map<int, String> weatherConditionLabels = {
    200: 'Thunderstorm',
    201: 'Thunderstorm with rain',
    202: 'Thunderstorm with heavy rain',
    210: 'Light thunderstorm',
    211: 'Thunderstorm',
    212: 'Heavy thunderstorm',
    221: 'Ragged thunderstorm',
    230: 'Thunderstorm with light drizzle',
    231: 'Thunderstorm with drizzle',
    232: 'Thunderstorm with heavy drizzle',
    300: 'Light drizzle',
    301: 'Drizzle',
    302: 'Heavy drizzle',
    310: 'Light rain and drizzle',
    311: 'Rain and drizzle',
    312: 'Heavy rain and drizzle',
    313: 'Shower rain and drizzle',
    314: 'Heavy shower rain and drizzle',
    321: 'Shower drizzle',
    500: 'Light rain',
    501: 'Moderate rain',
    502: 'Heavy rain',
    503: 'Very heavy rain',
    504: 'Extreme rain',
    511: 'Freezing rain',
    520: 'Light shower rain',
    521: 'Shower rain',
    522: 'Heavy shower rain',
    531: 'Ragged shower rain',
    600: 'Light snow',
    601: 'Snow',
    602: 'Heavy snow',
    610: 'Mix snow and rain',
    611: 'Sleet',
    612: 'Light shower sleet',
    613: 'Shower sleet',
    615: 'Light rain and snow',
    616: 'Rain and snow',
    620: 'Light shower snow',
    621: 'Shower snow',
    622: 'Heavy shower snow',
    701: 'Mist',
    711: 'Smoke',
    721: 'Haze',
    731: 'Sand/dust whirls',
    741: 'Fog',
    751: 'Sand',
    761: 'Dust',
    762: 'Volcanic ash',
    771: 'Squalls',
    781: 'Tornado',
    800: 'Clear sky',
    801: 'Few clouds',
    802: 'Scattered clouds',
    803: 'Broken clouds',
    804: 'Overcast clouds',
  };

  static String getConditionLabel(int code) {
    return weatherConditionLabels[code] ?? 'Unknown';
  }

  static String getLottieAsset(int code) {
    if (code >= 200 && code <= 232) {
      return 'assets/animations/thunderstorm.json';
    } else if (code >= 300 && code <= 321) {
      return 'assets/animations/drizzle.json';
    } else if (code >= 500 && code <= 531) {
      return 'assets/animations/rainy.json';
    } else if (code >= 600 && code <= 622) {
      return 'assets/animations/snowy.json';
    } else if (code >= 700 && code <= 781) {
      return 'assets/animations/foggy.json';
    } else if (code == 800) {
      return 'assets/animations/sunny.json';
    } else if (code >= 801 && code <= 804) {
      return 'assets/animations/cloudy.json';
    }
    return 'assets/animations/sunny.json';
  }

  static List<Color> getGradient(int code, bool isDay) {
    if (code >= 200 && code <= 232) {
      return const [Color(0xFF1a1a2e), Color(0xFF16213e), Color(0xFF0f3460)];
    } else if (code >= 300 && code <= 531) {
      return const [Color(0xFF1e3a5f), Color(0xFF162d47), Color(0xFF0d1b2a)];
    } else if (code >= 600 && code <= 622) {
      return const [Color(0xFF2d4a6e), Color(0xFF1e3a5f), Color(0xFF152d4a)];
    } else if (code >= 700 && code <= 781) {
      return const [Color(0xFF2d3748), Color(0xFF1a202c), Color(0xFF0d1b2a)];
    } else if (code == 800) {
      return isDay
          ? const [Color(0xFF1a3a6b), Color(0xFF0f2447), Color(0xFF0d1b2a)]
          : const [Color(0xFF0a0f1e), Color(0xFF0d1b2a), Color(0xFF0f2447)];
    } else if (code >= 801 && code <= 804) {
      return const [Color(0xFF2d3748), Color(0xFF1a202c), Color(0xFF0d1b2a)];
    }
    return const [Color(0xFF1a3a6b), Color(0xFF0f2447), Color(0xFF0d1b2a)];
  }

  static String getUVLabel(double uvi) {
    if (uvi < 3) {
      return 'Low';
    } else if (uvi < 6) {
      return 'Moderate';
    } else if (uvi < 8) {
      return 'High';
    } else if (uvi < 11) {
      return 'Very High';
    } else {
      return 'Extreme';
    }
  }

  static String getWindDirection(double degrees) {
    const directions = ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW'];
    final index = ((degrees + 22.5) / 45).floor() % 8;
    return directions[index];
  }

  static String getWeatherEmoji(int code, bool isDay) {
    if (code >= 200 && code <= 232) {
      return '⛈️';
    } else if (code >= 300 && code <= 321) {
      return '🌦️';
    } else if (code >= 500 && code <= 531) {
      return '🌧️';
    } else if (code >= 600 && code <= 622) {
      return '❄️';
    } else if (code >= 700 && code <= 781) {
      return '🌫️';
    } else if (code == 800) {
      return isDay ? '☀️' : '🌙';
    } else if (code >= 801 && code <= 804) {
      return '☁️';
    }
    return '🌤️';
  }

  /// Calculate dew point in Celsius
  /// Formula: T - ((100 - RH) / 5)
  static double calculateDewPoint(double temperature, int humidity) {
    return temperature - ((100 - humidity) / 5);
  }

  /// Get Beaufort scale description from wind speed in m/s
  static String getBeaufortScale(double windSpeedMs) {
    // Convert m/s to Beaufort scale (km/h = m/s * 3.6)
    final windKmh = windSpeedMs * 3.6;

    if (windKmh < 1) {
      return 'Calm';
    } else if (windKmh < 6) {
      return 'Light Air';
    } else if (windKmh < 12) {
      return 'Light Breeze';
    } else if (windKmh < 20) {
      return 'Gentle Breeze';
    } else if (windKmh < 29) {
      return 'Moderate Breeze';
    } else if (windKmh < 39) {
      return 'Fresh Breeze';
    } else if (windKmh < 50) {
      return 'Strong Breeze';
    } else if (windKmh < 62) {
      return 'Near Gale';
    } else if (windKmh < 75) {
      return 'Gale';
    } else if (windKmh < 89) {
      return 'Strong Gale';
    } else if (windKmh < 103) {
      return 'Storm';
    } else if (windKmh < 118) {
      return 'Violent Storm';
    } else {
      return 'Hurricane';
    }
  }

  /// Get rain probability based on weather code
  /// Returns 0-100 percentage
  static int getRainProbability(int weatherCode) {
    if (weatherCode >= 200 && weatherCode <= 232) {
      // Thunderstorm
      return 90;
    } else if (weatherCode >= 300 && weatherCode <= 321) {
      // Drizzle
      return 60;
    } else if (weatherCode >= 500 && weatherCode <= 531) {
      // Rain
      return 80;
    } else if (weatherCode >= 600 && weatherCode <= 622) {
      // Snow (count as precipitation)
      return 70;
    } else if (weatherCode >= 700 && weatherCode <= 781) {
      // Fog/mist/haze - no rain
      return 5;
    } else if (weatherCode >= 801 && weatherCode <= 804) {
      // Clouds
      return 20;
    } else if (weatherCode == 800) {
      // Clear
      return 0;
    }
    return 0;
  }

  /// Get UV Index label for display
  /// Returns "0" if unavailable (when UVI is null or 0)
  static String getUVIndexDisplay(double? uvi) {
    if (uvi == null || uvi == 0) {
      return '0';
    }
    return uvi.toStringAsFixed(1);
  }
}
