import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather_app/features/weather/data/models/hourly_weather_model.dart';
import 'package:weather_app/features/weather/domain/entities/city.dart';
import 'package:weather_app/features/weather/domain/entities/current_weather.dart';
import 'package:weather_app/features/weather/domain/entities/forecast.dart';
import 'package:weather_app/features/weather/domain/entities/hourly_weather.dart';
import 'package:weather_app/features/weather/domain/repositories/weather_repository.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../datasources/weather_local_datasource.dart';
import '../datasources/weather_remote_datasource.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;
  final WeatherLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  WeatherRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, CurrentWeather>> getCurrentWeather(
    double lat,
    double lon,
  ) async {
    if (!await networkInfo.isConnected) {
      try {
        final cached = await localDataSource.getCachedCurrentWeather();
        return Right(cached.toEntity());
      } on CacheException {
        return const Left(NetworkFailure());
      }
    }

    try {
      final result = await remoteDataSource.getCurrentWeatherByCoords(lat, lon);
      await localDataSource.cacheCurrentWeather(result);
      return Right(result.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<HourlyWeather>>> getHourlyForecast(
    double lat,
    double lon,
  ) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final result = await remoteDataSource.getForecastByCoords(lat, lon);
      final hourlyList = <HourlyWeatherModel>[];

      for (final item
          in (result.toJson()['list'] as List).cast<Map<String, dynamic>>()) {
        final hourly = HourlyWeatherModel.fromJson(item);
        hourlyList.add(hourly);
      }

      return Right(hourlyList.map((h) => h.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Forecast>> getFiveDayForecast(
    double lat,
    double lon,
  ) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final result = await remoteDataSource.getForecastByCoords(lat, lon);
      return Right(result.toEntity());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<City>>> searchCity(String query) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final result = await remoteDataSource.searchCity(query);
      return Right(result.map((city) => city.toEntity()).toList());
    } on ServerException catch (e) {
      if (e.message.contains('not found')) {
        return Left(NotFoundFailure(query));
      }
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Position>> getCurrentLocation() async {
    try {
      // ✅ Check if location service is enabled
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const Left(LocationFailure('Location services are disabled'));
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return const Left(LocationFailure('Location permission denied'));
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return const Left(
          LocationFailure('Location permission permanently denied'),
        );
      }

      // ✅ Fixed — removed locationSettings, works on all geolocator versions
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      return Right(position);
    } catch (e) {
      return Left(LocationFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CurrentWeather>> getCachedWeather() async {
    try {
      final result = await localDataSource.getCachedCurrentWeather();
      return Right(result.toEntity());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}