import 'package:equatable/equatable.dart';

class CurrentWeather extends Equatable {
  const CurrentWeather({
    required this.cityName,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.temperature,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.humidity,
    required this.windSpeed,
    required this.windDeg,
    required this.visibility,
    required this.pressure,
    required this.weatherCode,
    required this.weatherDescription,
    required this.icon,
    required this.sunrise,
    required this.sunset,
    required this.dt,
    this.clouds = 0,        // ✅ Added — cloud coverage %
    this.rainLastHour = 0.0, // ✅ Added — rain volume mm/h
  });

  final String cityName;
  final String country;
  final double latitude;
  final double longitude;
  final double temperature;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int humidity;
  final double windSpeed;
  final double windDeg;
  final double visibility;
  final int pressure;
  final int weatherCode;
  final String weatherDescription;
  final String icon;
  final DateTime sunrise;
  final DateTime sunset;
  final DateTime dt;
  final int clouds;          // ✅ Added
  final double rainLastHour; // ✅ Added

  @override
  List<Object?> get props => [
    cityName,
    country,
    latitude,
    longitude,
    temperature,
    feelsLike,
    tempMin,
    tempMax,
    humidity,
    windSpeed,
    windDeg,
    visibility,
    pressure,
    weatherCode,
    weatherDescription,
    icon,
    sunrise,
    sunset,
    dt,
    clouds,          // ✅ Added
    rainLastHour,    // ✅ Added
  ];
}