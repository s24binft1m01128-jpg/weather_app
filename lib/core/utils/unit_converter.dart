class UnitConverter {
  static double celsiusToFahrenheit(double celsius) {
    return (celsius * 9 / 5) + 32;
  }

  static double fahrenheitToCelsius(double fahrenheit) {
    return (fahrenheit - 32) * 5 / 9;
  }

  static double msToKmh(double ms) {
    return ms * 3.6;
  }

  static double kmhToMph(double kmh) {
    return kmh * 0.621371;
  }

  static double msToMph(double ms) {
    return ms * 2.236936;
  }

  static String formatTemp(double celsius, bool isCelsius) {
    if (isCelsius) {
      return '${celsius.toStringAsFixed(1)}°C';
    } else {
      final fahrenheit = celsiusToFahrenheit(celsius);
      return '${fahrenheit.toStringAsFixed(1)}°F';
    }
  }

  static String formatWindSpeed(double ms, bool useMetric) {
    if (useMetric) {
      final kmh = msToKmh(ms);
      return '${kmh.toStringAsFixed(1)} km/h';
    } else {
      final mph = msToMph(ms);
      return '${mph.toStringAsFixed(1)} mph';
    }
  }

  static String formatVisibility(double meters) {
    if (meters >= 1000) {
      final km = meters / 1000;
      return '${km.toStringAsFixed(1)} km';
    }
    return '${meters.toStringAsFixed(0)} m';
  }

  static String formatPressure(double hpa) {
    return '${hpa.toStringAsFixed(0)} hPa';
  }
}
