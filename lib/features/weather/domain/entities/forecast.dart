import 'package:equatable/equatable.dart';

/// Represents a single day's forecast.
class ForecastDay extends Equatable {
  const ForecastDay({
    required this.date,
    required this.tempMin,
    required this.tempMax,
    required this.weatherCode,
    required this.weatherDescription,
    required this.humidity,
    required this.windSpeed,
    required this.precipitationProbability,
  });

  final DateTime date;
  final double tempMin;
  final double tempMax;
  final int weatherCode;
  final String weatherDescription;
  final int humidity;
  final double windSpeed;
  final double precipitationProbability;

  @override
  List<Object?> get props => [
    date,
    tempMin,
    tempMax,
    weatherCode,
    weatherDescription,
    humidity,
    windSpeed,
    precipitationProbability,
  ];
}

/// Contains a list of daily forecasts.
class Forecast extends Equatable {
  const Forecast({required this.days});
  final List<ForecastDay> days;

  @override
  List<Object?> get props => [days];
}
