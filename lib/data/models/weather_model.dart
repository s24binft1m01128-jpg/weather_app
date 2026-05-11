import 'package:intl/intl.dart';

class WeatherModel {
  final String cityName;
  final String country;
  final double temperature;
  final double feelsLike;
  final double humidity;
  final double visibility;
  final double windSpeed;
  final int windDegree;
  final double pressure;
  final String condition;
  final int conditionCode;
  final String description;
  final int sunrise;
  final int sunset;
  final int timezoneOffset;
  final double latitude;
  final double longitude;
  final List<ForecastDay> forecastDays;

  WeatherModel({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.visibility,
    required this.windSpeed,
    required this.windDegree,
    required this.pressure,
    required this.condition,
    required this.conditionCode,
    required this.description,
    required this.sunrise,
    required this.sunset,
    required this.timezoneOffset,
    required this.latitude,
    required this.longitude,
    required this.forecastDays,
  });

  String get fullCityName => '$cityName, $country';

  String get windDirectionCardinal {
    final dirs = [
      'N',
      'NNE',
      'NE',
      'ENE',
      'E',
      'ESE',
      'SE',
      'SSE',
      'S',
      'SSW',
      'SW',
      'WSW',
      'W',
      'WNW',
      'NW',
      'NNW'
    ];
    final index = ((windDegree + 11.25) / 22.5).toInt() % 16;
    return dirs[index];
  }

  String get beaufortScale => _getBeaufortScale(windSpeed);

  String _getBeaufortScale(double windSpeedMs) {
    if (windSpeedMs < 0.5) return 'Calm';
    if (windSpeedMs < 1.6) return 'Light Air';
    if (windSpeedMs < 3.4) return 'Light Breeze';
    if (windSpeedMs < 5.5) return 'Gentle Breeze';
    if (windSpeedMs < 8.0) return 'Moderate Breeze';
    if (windSpeedMs < 10.8) return 'Fresh Breeze';
    if (windSpeedMs < 13.9) return 'Strong Breeze';
    if (windSpeedMs < 17.2) return 'Near Gale';
    if (windSpeedMs < 20.8) return 'Gale';
    if (windSpeedMs < 24.4) return 'Strong Gale';
    if (windSpeedMs < 28.5) return 'Storm';
    if (windSpeedMs < 32.7) return 'Violent Storm';
    return 'Hurricane Force';
  }

  factory WeatherModel.fromJson(Map<String, dynamic> json,
      {List<ForecastDay>? forecastDays}) {
    return WeatherModel(
      cityName: json['name'] ?? 'Unknown',
      country: json['sys']['country'] ?? '',
      temperature: (json['main']['temp'] ?? 0).toDouble(),
      feelsLike: (json['main']['feels_like'] ?? 0).toDouble(),
      humidity: (json['main']['humidity'] ?? 0).toDouble(),
      visibility: ((json['visibility'] ?? 0) / 1000).toDouble(),
      windSpeed: (json['wind']['speed'] ?? 0).toDouble(),
      windDegree: json['wind']['deg'] ?? 0,
      pressure: (json['main']['pressure'] ?? 0).toDouble(),
      condition: json['weather'][0]['main'] ?? 'Unknown',
      conditionCode: json['weather'][0]['id'] ?? 0,
      description: json['weather'][0]['description'] ?? '',
      sunrise: json['sys']['sunrise'] ?? 0,
      sunset: json['sys']['sunset'] ?? 0,
      timezoneOffset: json['timezone'] ?? 0,
      latitude: (json['coord']['lat'] ?? 0).toDouble(),
      longitude: (json['coord']['lon'] ?? 0).toDouble(),
      forecastDays: forecastDays ?? [],
    );
  }
}

class ForecastDay {
  final DateTime dateTime;
  final double tempMin;
  final double tempMax;
  final String condition;
  final int conditionCode;
  final String description;
  final double humidity;
  final double windSpeed;
  final int windDegree;
  final double pressure;

  ForecastDay({
    required this.dateTime,
    required this.tempMin,
    required this.tempMax,
    required this.condition,
    required this.conditionCode,
    required this.description,
    required this.humidity,
    required this.windSpeed,
    required this.windDegree,
    required this.pressure,
  });

  String get dayName => DateFormat('EEEE').format(dateTime);
  String get shortDate => DateFormat('MMM d').format(dateTime);

  factory ForecastDay.fromJson(Map<String, dynamic> json) {
    return ForecastDay(
      dateTime: DateTime.fromMillisecondsSinceEpoch(
        (json['dt'] ?? 0) * 1000,
        isUtc: true,
      ),
      tempMin: (json['main']['temp_min'] ?? 0).toDouble(),
      tempMax: (json['main']['temp_max'] ?? 0).toDouble(),
      condition: json['weather'][0]['main'] ?? 'Unknown',
      conditionCode: json['weather'][0]['id'] ?? 0,
      description: json['weather'][0]['description'] ?? '',
      humidity: (json['main']['humidity'] ?? 0).toDouble(),
      windSpeed: (json['wind']['speed'] ?? 0).toDouble(),
      windDegree: json['wind']['deg'] ?? 0,
      pressure: (json['main']['pressure'] ?? 0).toDouble(),
    );
  }
}

class WeatherException implements Exception {
  final String message;
  final String? code;

  WeatherException(this.message, {this.code});

  @override
  String toString() => message;
}

class NetworkException extends WeatherException {
  NetworkException(String message) : super(message, code: 'NETWORK_ERROR');
}

class TimeoutException extends WeatherException {
  TimeoutException(String message) : super(message, code: 'TIMEOUT_ERROR');
}

class NotFoundException extends WeatherException {
  NotFoundException(String message) : super(message, code: 'NOT_FOUND_ERROR');
}

class ServerException extends WeatherException {
  ServerException(String message) : super(message, code: 'SERVER_ERROR');
}

class ApiException extends WeatherException {
  ApiException(String message) : super(message, code: 'API_ERROR');
}
