import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/city_model.dart';
import '../models/current_weather_model.dart';
import '../models/forecast_model.dart';

abstract class WeatherRemoteDataSource {
  Future<CurrentWeatherModel> getCurrentWeatherByCoords(double lat, double lon);

  Future<ForecastModel> getForecastByCoords(double lat, double lon);

  Future<List<CityModel>> searchCity(String query, {int limit = 5});
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  WeatherRemoteDataSourceImpl({required Dio dio, required Dio geoDio})
    : _dio = dio,
      _geoDio = geoDio;

  final Dio _dio;
  final Dio _geoDio;

  @override
  Future<CurrentWeatherModel> getCurrentWeatherByCoords(
    double lat,
    double lon,
  ) async {
    try {
      final response = await _dio.get(
        ApiConstants.currentWeather,
        queryParameters: {
          'lat': lat,
          'lon': lon,
          'units': ApiConstants.defaultUnits,
          'appid': ApiConstants.apiKey, // ✅ Added
        },
      );

      if (response.statusCode == 200) {
        return CurrentWeatherModel.fromJson(
          response.data as Map<String, dynamic>,
        );
      } else {
        throw ServerException(
          'Failed to fetch weather: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw ServerException(_handleDioException(e));
    }
  }

  @override
  Future<ForecastModel> getForecastByCoords(double lat, double lon) async {
    try {
      final response = await _dio.get(
        ApiConstants.forecast,
        queryParameters: {
          'lat': lat,
          'lon': lon,
          'units': ApiConstants.defaultUnits,
          'cnt': ApiConstants.forecastCount,
          'appid': ApiConstants.apiKey, // ✅ Added
        },
      );

      if (response.statusCode == 200) {
        return ForecastModel.fromJson(response.data as Map<String, dynamic>);
      } else {
        throw ServerException(
          'Failed to fetch forecast: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw ServerException(_handleDioException(e));
    }
  }

  @override
  Future<List<CityModel>> searchCity(String query, {int limit = 5}) async {
    try {
      final response = await _geoDio.get(
        ApiConstants.geocoding,
        queryParameters: {
          'q': query,
          'limit': limit,
          'appid': ApiConstants.apiKey, // ✅ Added
        },
      );

      if (response.statusCode == 200) {
        final list = response.data as List<dynamic>? ?? [];
        return list
            .map((city) => CityModel.fromJson(city as Map<String, dynamic>))
            .toList();
      } else {
        throw ServerException(
          'Failed to search cities: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw ServerException(_handleDioException(e));
    }
  }

  String _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Request timed out';
      case DioExceptionType.badResponse:
        if (e.response?.statusCode == 401) {
          return 'Invalid API key';
        } else if (e.response?.statusCode == 404) {
          return 'City not found';
        } else if (e.response?.statusCode == 429) {
          return 'Rate limit exceeded';
        }
        return 'Server error: ${e.response?.statusCode}';
      case DioExceptionType.cancel:
        return 'Request cancelled';
      case DioExceptionType.unknown:
        return e.message ?? 'Unknown error occurred';
      default:
        return 'Network error';
    }
  }
}