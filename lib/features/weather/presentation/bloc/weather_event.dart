import 'package:equatable/equatable.dart';

abstract class WeatherEvent extends Equatable {
  const WeatherEvent();

  @override
  List<Object?> get props => [];
}

class LoadWeatherByLocation extends WeatherEvent {
  const LoadWeatherByLocation();
}

class LoadWeatherByCity extends WeatherEvent {
  final String cityName;

  const LoadWeatherByCity(this.cityName);

  @override
  List<Object?> get props => [cityName];
}

class LoadWeatherByCoords extends WeatherEvent {
  final double lat;
  final double lon;

  const LoadWeatherByCoords({required this.lat, required this.lon});

  @override
  List<Object?> get props => [lat, lon];
}

class RefreshWeather extends WeatherEvent {
  const RefreshWeather();
}

class ToggleTemperatureUnit extends WeatherEvent {
  const ToggleTemperatureUnit();
}
