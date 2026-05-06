import 'package:weather_app/features/weather/domain/entities/hourly_weather.dart';

/// Model for hourly weather data extending the domain entity.
class HourlyWeatherModel extends HourlyWeather {
  const HourlyWeatherModel({
    required super.dt,
    required super.temperature,
    required super.weatherCode,
    required super.precipitationProbability,
    required super.windSpeed,
    required super.humidity,
  });

  /// Creates a model instance from OpenWeatherMap API JSON response.
  factory HourlyWeatherModel.fromJson(Map<String, dynamic> json) {
    return HourlyWeatherModel(
      dt: DateTime.fromMillisecondsSinceEpoch(
        (json['dt'] as int?) ?? 0 * 1000,
        isUtc: true,
      ),
      temperature: (json['main']['temp'] as num?)?.toDouble() ?? 0.0,
      weatherCode: (json['weather'] as List).isNotEmpty
          ? json['weather'][0]['id'] as int? ?? 800
          : 800,
      precipitationProbability: (json['pop'] as num?)?.toDouble() ?? 0.0,
      windSpeed: (json['wind']['speed'] as num?)?.toDouble() ?? 0.0,
      humidity: json['main']['humidity'] as int? ?? 0,
    );
  }

  /// Converts model to JSON for caching purposes.
  Map<String, dynamic> toJson() {
    return {
      'dt': (dt.millisecondsSinceEpoch / 1000).toInt(),
      'main': {'temp': temperature, 'humidity': humidity},
      'weather': [
        {'id': weatherCode},
      ],
      'wind': {'speed': windSpeed},
      'pop': precipitationProbability,
    };
  }

  /// Converts model to domain entity.
  HourlyWeather toEntity() {
    return HourlyWeather(
      dt: dt,
      temperature: temperature,
      weatherCode: weatherCode,
      precipitationProbability: precipitationProbability,
      windSpeed: windSpeed,
      humidity: humidity,
    );
  }
}
