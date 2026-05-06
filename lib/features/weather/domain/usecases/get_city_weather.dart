import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/current_weather.dart';
import '../repositories/weather_repository.dart';

class GetCityWeather extends UseCase<CurrentWeather, GetCityWeatherParams> {
  final WeatherRepository repository;

  GetCityWeather(this.repository);

  @override
  Future<Either<Failure, CurrentWeather>> call(
    GetCityWeatherParams params,
  ) async {
    final citySearchResult = await repository.searchCity(params.cityName);

    return citySearchResult.fold((failure) => Left(failure), (cities) {
      if (cities.isEmpty) {
        return Left(NotFoundFailure(params.cityName));
      }
      final firstCity = cities.first;
      return repository.getCurrentWeather(firstCity.lat, firstCity.lon);
    });
  }
}

class GetCityWeatherParams {
  final String cityName;

  const GetCityWeatherParams({required this.cityName});
}
