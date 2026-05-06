import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import '../core/constants/api_constants.dart';
import '../core/network/network_info.dart';
import '../features/weather/data/datasources/weather_local_datasource.dart';
import '../features/weather/data/datasources/weather_remote_datasource.dart';
import '../features/weather/data/repositories/weather_repository_impl.dart';
import '../features/weather/domain/repositories/weather_repository.dart';
import '../features/weather/domain/usecases/get_city_weather.dart';
import '../features/weather/domain/usecases/get_current_weather.dart';
import '../features/weather/domain/usecases/get_forecast.dart';
import '../features/weather/domain/usecases/get_location_weather.dart';
import '../features/weather/presentation/bloc/search_bloc.dart';
import '../features/weather/presentation/bloc/theme_cubit.dart';
import '../features/weather/presentation/bloc/weather_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External — Dio instances
  sl.registerSingleton<Dio>(_createDio(), instanceName: 'weather');
  sl.registerSingleton<Dio>(_createGeoDio(), instanceName: 'geo');

  // InternetConnectionChecker — not available on web (uses sockets)
  if (!kIsWeb) {
    sl.registerSingleton<InternetConnectionChecker>(
      InternetConnectionChecker.createInstance(),
    );
  }

  // Hive boxes
  final weatherCacheBox = await Hive.openBox('weather_cache');
  final settingsBox = await Hive.openBox('settings');
  sl.registerSingleton<Box>(weatherCacheBox, instanceName: 'weather_cache');
  sl.registerSingleton<Box>(settingsBox, instanceName: 'settings');

  // Core — NetworkInfo with InternetConnectionChecker dependency
  // On web, create a mock NetworkInfo that always returns true
  if (!kIsWeb) {
    sl.registerSingleton<NetworkInfo>(
      NetworkInfoImpl(sl<InternetConnectionChecker>()),
    );
  } else {
    // Web: Always connected (no socket support on web)
    sl.registerSingleton<NetworkInfo>(
      _WebNetworkInfo(),
    );
  }

  // Data sources
  sl.registerSingleton<WeatherRemoteDataSource>(
    WeatherRemoteDataSourceImpl(
      dio: sl<Dio>(instanceName: 'weather'),
      geoDio: sl<Dio>(instanceName: 'geo'),
    ),
  );
  sl.registerSingleton<WeatherLocalDataSource>(
    WeatherLocalDataSourceImpl(
      weatherBox: sl<Box>(instanceName: 'weather_cache'),
    ),
  );

  // Repositories
  sl.registerSingleton<WeatherRepository>(
    WeatherRepositoryImpl(
      remoteDataSource: sl<WeatherRemoteDataSource>(),
      localDataSource: sl<WeatherLocalDataSource>(),
      networkInfo: sl<NetworkInfo>(),
    ),
  );

  // Use cases
  sl.registerSingleton<GetCurrentWeather>(
    GetCurrentWeather(sl<WeatherRepository>()),
  );
  sl.registerSingleton<GetForecast>(
    GetForecast(sl<WeatherRepository>()),
  );
  sl.registerSingleton<GetCityWeather>(
    GetCityWeather(sl<WeatherRepository>()),
  );
  sl.registerSingleton<GetLocationWeather>(
    GetLocationWeather(sl<WeatherRepository>()),
  );

  // BLoCs as factories to avoid stream/memory leaks
  sl.registerFactory<WeatherBloc>(
    () => WeatherBloc(
      getLocationWeather: sl<GetLocationWeather>(),
      getCurrentWeather: sl<GetCurrentWeather>(),
      getCityWeather: sl<GetCityWeather>(),
      getForecast: sl<GetForecast>(),
    ),
  );

  sl.registerFactory<SearchBloc>(
    () => SearchBloc(getCityWeather: sl<GetCityWeather>()),
  );

  // Singleton — persists app-wide theme state
  sl.registerSingleton<ThemeCubit>(
    ThemeCubit(settingsBox: sl<Box>(instanceName: 'settings')),
  );
}

Dio _createDio() {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: ApiConstants.connectTimeout),
      receiveTimeout: const Duration(seconds: ApiConstants.receiveTimeout),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  final apiKey = _getApiKey();
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        options.queryParameters['appid'] = apiKey;
        return handler.next(options);
      },
    ),
  );

  return dio;
}

/// Retrieves the OpenWeatherMap API key based on the platform.
/// On web, uses compile-time environment variables.
/// On mobile/desktop, uses dotenv.env loaded from .env file.
String _getApiKey() {
  if (kIsWeb) {
    return const String.fromEnvironment('OWM_API_KEY', defaultValue: '');
  } else {
    return dotenv.env['OWM_API_KEY'] ?? '';
  }
}

Dio _createGeoDio() {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.geoUrl,
      connectTimeout: const Duration(seconds: ApiConstants.connectTimeout),
      receiveTimeout: const Duration(seconds: ApiConstants.receiveTimeout),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  final apiKey = _getApiKey();
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        options.queryParameters['appid'] = apiKey;
        return handler.next(options);
      },
    ),
  );

  return dio;
}

/// A web-safe implementation of [NetworkInfo] that always reports
/// the device as connected, since dart:io sockets are unavailable on web.
class _WebNetworkInfo implements NetworkInfo {
  @override
  Future<bool> get isConnected async => true;
}