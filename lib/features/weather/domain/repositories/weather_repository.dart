import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import '../../../../core/errors/failures.dart';
import '../entities/current_weather.dart';
import '../entities/city.dart';
import '../entities/forecast.dart';
import '../entities/hourly_weather.dart';

abstract class WeatherRepository {
  Future<Either<Failure, CurrentWeather>> getCurrentWeather(
    double lat,
    double lon,
  );

  Future<Either<Failure, List<HourlyWeather>>> getHourlyForecast(
    double lat,
    double lon,
  );

  Future<Either<Failure, Forecast>> getFiveDayForecast(double lat, double lon);

  Future<Either<Failure, List<City>>> searchCity(String query);

  Future<Either<Failure, Position>> getCurrentLocation();

  Future<Either<Failure, CurrentWeather>> getCachedWeather();
}
