import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/forecast.dart';
import '../repositories/weather_repository.dart';

class GetForecast extends UseCase<Forecast, GetForecastParams> {
  final WeatherRepository repository;

  GetForecast(this.repository);

  @override
  Future<Either<Failure, Forecast>> call(GetForecastParams params) async {
    return await repository.getFiveDayForecast(params.lat, params.lon);
  }
}

class GetForecastParams {
  final double lat;
  final double lon;

  const GetForecastParams({required this.lat, required this.lon});
}
