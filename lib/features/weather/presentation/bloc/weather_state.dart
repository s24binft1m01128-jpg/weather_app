import 'package:equatable/equatable.dart';
import '../../domain/entities/current_weather.dart';
import '../../domain/entities/forecast.dart';
import '../../domain/entities/hourly_weather.dart';
import '../../../../core/errors/failures.dart';

abstract class WeatherState extends Equatable {
  const WeatherState();

  @override
  List<Object?> get props => [];
}

class WeatherInitial extends WeatherState {
  const WeatherInitial();
}

class WeatherLoading extends WeatherState {
  const WeatherLoading();
}

class WeatherLoaded extends WeatherState {
  final CurrentWeather current;
  final List<HourlyWeather> hourly;
  final Forecast forecast;
  final bool isCelsius;

  const WeatherLoaded({
    required this.current,
    required this.hourly,
    required this.forecast,
    required this.isCelsius,
  });

  @override
  List<Object?> get props => [current, hourly, forecast, isCelsius];

  WeatherLoaded copyWith({
    CurrentWeather? current,
    List<HourlyWeather>? hourly,
    Forecast? forecast,
    bool? isCelsius,
  }) {
    return WeatherLoaded(
      current: current ?? this.current,
      hourly: hourly ?? this.hourly,
      forecast: forecast ?? this.forecast,
      isCelsius: isCelsius ?? this.isCelsius,
    );
  }
}

class WeatherError extends WeatherState {
  final Failure failure;

  const WeatherError(this.failure);

  @override
  List<Object?> get props => [failure];
}

class WeatherRefreshing extends WeatherState {
  final WeatherLoaded previousState;

  const WeatherRefreshing(this.previousState);

  @override
  List<Object?> get props => [previousState];
}
