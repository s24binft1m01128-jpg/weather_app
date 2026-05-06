import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/current_weather.dart';
import '../repositories/weather_repository.dart';

class GetLocationWeather extends UseCase<CurrentWeather, NoParams> {
  final WeatherRepository repository;

  GetLocationWeather(this.repository);

  @override
  Future<Either<Failure, CurrentWeather>> call(NoParams params) async {
    final locationResult = await repository.getCurrentLocation();

    return locationResult.fold(
      (failure) => Left(failure),
      (position) =>
          repository.getCurrentWeather(position.latitude, position.longitude),
    );
  }
}
