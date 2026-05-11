import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/weather_model.dart';
import '../models/geocoding_model.dart';
import '../../core/constants.dart';

class WeatherService {
  late final Dio _dio;
  late final Dio _geocodingDio;
  WeatherModel? _cachedWeather;

  WeatherService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: OPEN_WEATHER_BASE_URL,
        connectTimeout: API_TIMEOUT,
        receiveTimeout: API_TIMEOUT,
        sendTimeout: API_TIMEOUT,
      ),
    );

    _geocodingDio = Dio(
      BaseOptions(
        baseUrl: 'https://api.openweathermap.org/geo/1.0',
        connectTimeout: API_TIMEOUT,
        receiveTimeout: API_TIMEOUT,
        sendTimeout: API_TIMEOUT,
      ),
    );
  }

  /// Parse and normalize city input
  String _parseCity(String input) {
    return input.trim().replaceAll(RegExp(r'\s*,\s*'), ',');
  }

  /// Build query parameter from city input (supports city or city,country)
  String _buildQueryParam(String input) {
    final parsed = _parseCity(input);
    final parts = parsed.split(',');

    if (parts.length == 1) {
      return 'q=${Uri.encodeComponent(parts[0].trim())}';
    }

    final city = parts[0].trim();
    final country = parts[1].trim();
    return 'q=${Uri.encodeComponent(city)},${Uri.encodeComponent(country)}';
  }

  /// Get current weather for a city with error handling and retry
  Future<WeatherModel> getCurrentWeather(String cityName) async {
    try {
      return await _executeWithRetry(
        () => _fetchCurrentWeather(cityName),
      );
    } catch (e) {
      if (kDebugMode) print('Error fetching current weather: $e');
      rethrow;
    }
  }

  /// Get weather by coordinates with error handling and retry
  Future<WeatherModel> getWeatherByCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      return await _executeWithRetry(
        () => _fetchWeatherByCoordinates(latitude, longitude),
      );
    } catch (e) {
      if (kDebugMode) print('Error fetching weather by coordinates: $e');
      rethrow;
    }
  }

  /// Get 5-day/3-hour forecast with error handling and retry
  Future<List<ForecastDay>> getForecast(String cityName) async {
    try {
      final response = await _executeWithRetry(
        () => _fetchForecast(cityName),
      );
      return response;
    } catch (e) {
      if (kDebugMode) print('Error fetching forecast: $e');
      rethrow;
    }
  }

  /// Search for cities by name (for autocomplete)
  Future<List<GeocodingResult>> searchCities(String query) async {
    if (query.trim().isEmpty) return [];

    try {
      final response = await _geocodingDio.get(
        '/direct',
        queryParameters: {
          'q': query,
          'limit': 5,
          'appid': OPEN_WEATHER_MAP_API_KEY,
        },
      );

      if (response.statusCode != 200) {
        throw ServerException('Server returned ${response.statusCode}');
      }

      final List<dynamic> data = response.data ?? [];
      return data
          .map((item) => GeocodingResult.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      if (kDebugMode) print('DioException in searchCities: ${e.message}');
      throw _handleDioException(e);
    }
  }

  /// Get cached weather
  WeatherModel? getCachedWeather() => _cachedWeather;

  /// Private methods
  Future<WeatherModel> _fetchCurrentWeather(String cityName) async {
    try {
      final queryParam = _buildQueryParam(cityName);
      final response = await _dio.get(
        '/weather?$queryParam&appid=$OPEN_WEATHER_MAP_API_KEY&units=metric',
      );

      if (response.statusCode != 200) {
        throw ServerException('Server returned ${response.statusCode}');
      }

      final forecastDays =
          await _fetchForecast(cityName).catchError((_) => <ForecastDay>[]);

      final weather = WeatherModel.fromJson(
        response.data as Map<String, dynamic>,
        forecastDays: forecastDays,
      );

      _cachedWeather = weather;
      if (kDebugMode) print('✓ Weather fetched for $cityName');

      return weather;
    } on DioException catch (e) {
      if (kDebugMode) {
        print('DioException in _fetchCurrentWeather: ${e.message}');
      }
      throw _handleDioException(e);
    }
  }

  Future<WeatherModel> _fetchWeatherByCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      final response = await _dio.get(
        '/weather',
        queryParameters: {
          'lat': latitude,
          'lon': longitude,
          'appid': OPEN_WEATHER_MAP_API_KEY,
          'units': 'metric',
        },
      );

      if (response.statusCode != 200) {
        throw ServerException('Server returned ${response.statusCode}');
      }

      final forecastDays =
          await _fetchForecastByCoordinates(latitude, longitude)
              .catchError((_) => <ForecastDay>[]);

      final weather = WeatherModel.fromJson(
        response.data as Map<String, dynamic>,
        forecastDays: forecastDays,
      );

      _cachedWeather = weather;
      if (kDebugMode) {
        print('✓ Weather fetched for coordinates ($latitude, $longitude)');
      }

      return weather;
    } on DioException catch (e) {
      if (kDebugMode) {
        print('DioException in _fetchWeatherByCoordinates: ${e.message}');
      }
      throw _handleDioException(e);
    }
  }

  Future<List<ForecastDay>> _fetchForecast(String cityName) async {
    try {
      final queryParam = _buildQueryParam(cityName);
      final response = await _dio.get(
        '/forecast?$queryParam&appid=$OPEN_WEATHER_MAP_API_KEY&units=metric',
      );

      if (response.statusCode != 200) {
        throw ServerException('Server returned ${response.statusCode}');
      }

      final List<dynamic> list = response.data['list'] ?? [];

      final forecastDays = <ForecastDay>[];
      String lastDay = '';

      for (var item in list) {
        final day = ForecastDay.fromJson(item as Map<String, dynamic>);
        final dayStr = day.dateTime.toString().split(' ')[0];

        // Only add first entry of each day for 15-day view
        if (dayStr != lastDay) {
          forecastDays.add(day);
          lastDay = dayStr;
          if (forecastDays.length >= 15) break;
        }
      }

      if (kDebugMode) print('✓ Forecast fetched: ${forecastDays.length} days');
      return forecastDays;
    } on DioException catch (e) {
      if (kDebugMode) print('DioException in _fetchForecast: ${e.message}');
      throw _handleDioException(e);
    }
  }

  Future<List<ForecastDay>> _fetchForecastByCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      final response = await _dio.get(
        '/forecast',
        queryParameters: {
          'lat': latitude,
          'lon': longitude,
          'appid': OPEN_WEATHER_MAP_API_KEY,
          'units': 'metric',
        },
      );

      if (response.statusCode != 200) {
        throw ServerException('Server returned ${response.statusCode}');
      }

      final List<dynamic> list = response.data['list'] ?? [];

      final forecastDays = <ForecastDay>[];
      String lastDay = '';

      for (var item in list) {
        final day = ForecastDay.fromJson(item as Map<String, dynamic>);
        final dayStr = day.dateTime.toString().split(' ')[0];

        if (dayStr != lastDay) {
          forecastDays.add(day);
          lastDay = dayStr;
          if (forecastDays.length >= 15) break;
        }
      }

      if (kDebugMode) {
        print(
            '✓ Forecast fetched for coordinates: ${forecastDays.length} days');
      }
      return forecastDays;
    } on DioException catch (e) {
      if (kDebugMode) {
        print('DioException in _fetchForecastByCoordinates: ${e.message}');
      }
      throw _handleDioException(e);
    }
  }

  /// Handle DioException and throw appropriate WeatherException
  WeatherException _handleDioException(DioException e) {
    if (kDebugMode) {
      print('DioException type: ${e.type}, message: ${e.message}');
    }

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return TimeoutException(
          'Connection timeout. Please check your internet connection.',
        );
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        if (statusCode == 404) {
          return NotFoundException('City not found. Please try another city.');
        } else if (statusCode == 401) {
          return ApiException('Invalid API key. Please check configuration.');
        } else if (statusCode == 429) {
          return ApiException('Too many requests. Please wait a moment.');
        } else if (statusCode != null && statusCode >= 500) {
          return ServerException(
              'Server error ($statusCode). Please try again later.');
        }
        return ServerException('Server error: $statusCode');
      case DioExceptionType.connectionError:
        return NetworkException(
            'No internet connection. Please check your network.');
      case DioExceptionType.badCertificate:
        return NetworkException(
            'SSL certificate error. Please check your connection.');
      case DioExceptionType.cancel:
        return WeatherException('Request cancelled.');
      case DioExceptionType.unknown:
      default:
        return WeatherException('An unexpected error occurred: ${e.message}');
    }
  }

  /// Execute with retry logic
  Future<T> _executeWithRetry<T>(Future<T> Function() operation) async {
    int attempts = 0;
    late WeatherException lastException;

    while (attempts < API_RETRY_COUNT) {
      try {
        return await operation();
      } catch (e) {
        lastException =
            e is WeatherException ? e : WeatherException(e.toString());
        attempts++;

        if (kDebugMode) {
          print(
              'Attempt $attempts failed, retrying... (Max: $API_RETRY_COUNT)');
        }

        if (attempts < API_RETRY_COUNT) {
          await Future.delayed(
            Duration(milliseconds: 500 * attempts),
          );
        }
      }
    }

    throw lastException;
  }

  void dispose() {
    _dio.close();
  }
}
