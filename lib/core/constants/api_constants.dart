class ApiConstants {
  // ✅ Updated with activated key
  static const String apiKey = 'dc899eaeb835e0b5f70cac852b3d32d7';

  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';
  static const String geoUrl = 'https://api.openweathermap.org/geo/1.0';

  // Endpoints
  static const String currentWeather = '/weather';
  static const String forecast = '/forecast';
  static const String geocoding = '/direct';
  static const String reverseGeo = '/reverse';

  // Request timeouts (in seconds)
  static const int connectTimeout = 5;
  static const int receiveTimeout = 3;

  // Default values
  static const String defaultUnits = 'metric';
  static const int geocodingLimit = 5;
  static const int forecastCount = 40;
}