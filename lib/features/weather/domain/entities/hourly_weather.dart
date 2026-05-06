import 'package:equatable/equatable.dart';

/// Represents hourly weather data for a single time interval.
class HourlyWeather extends Equatable {
  const HourlyWeather({
    required this.dt,
    required this.temperature,
    required this.weatherCode,
    required this.precipitationProbability,
    required this.windSpeed,
    required this.humidity,
  });

  final DateTime dt;
  final double temperature;
  final int weatherCode;
  final double precipitationProbability;
  final double windSpeed;
  final int humidity;

  @override
  List<Object?> get props => [
    dt,
    temperature,
    weatherCode,
    precipitationProbability,
    windSpeed,
    humidity,
  ];
}
