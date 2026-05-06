import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_city_weather.dart';
import '../../domain/usecases/get_current_weather.dart';
import '../../domain/usecases/get_forecast.dart';
import '../../domain/usecases/get_location_weather.dart';
import '../../../../core/usecases/usecase.dart';
import 'weather_event.dart';
import 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final GetLocationWeather getLocationWeather;
  final GetCurrentWeather getCurrentWeather;
  final GetCityWeather getCityWeather;
  final GetForecast getForecast;

  double? _lastLat;
  double? _lastLon;
  bool _isCelsius = true;

  WeatherBloc({
    required this.getLocationWeather,
    required this.getCurrentWeather,
    required this.getCityWeather,
    required this.getForecast,
  }) : super(const WeatherInitial()) {
    on<LoadWeatherByLocation>(_onLoadWeatherByLocation);
    on<LoadWeatherByCity>(_onLoadWeatherByCity);
    on<LoadWeatherByCoords>(_onLoadWeatherByCoords);
    on<RefreshWeather>(_onRefreshWeather);
    on<ToggleTemperatureUnit>(_onToggleTemperatureUnit);
  }

  Future<void> _onLoadWeatherByLocation(
    LoadWeatherByLocation event,
    Emitter<WeatherState> emit,
  ) async {
    emit(const WeatherLoading());

    final result = await getLocationWeather(const NoParams());

    // ✅ Fixed — no nested async inside fold
    if (result.isLeft()) {
      result.fold((failure) => emit(WeatherError(failure)), (_) {});
      return;
    }

    final weather = result.getOrElse(() => throw Exception());
    _lastLat = weather.latitude;
    _lastLon = weather.longitude;

    final forecastResult = await getForecast(
      GetForecastParams(lat: weather.latitude, lon: weather.longitude),
    );

    forecastResult.fold(
      (failure) => emit(WeatherError(failure)),
      (forecast) => emit(
        WeatherLoaded(
          current: weather,
          hourly: const [],
          forecast: forecast,
          isCelsius: _isCelsius,
        ),
      ),
    );
  }

  Future<void> _onLoadWeatherByCity(
    LoadWeatherByCity event,
    Emitter<WeatherState> emit,
  ) async {
    emit(const WeatherLoading());

    final result = await getCityWeather(
      GetCityWeatherParams(cityName: event.cityName),
    );

    // ✅ Fixed — no nested async inside fold
    if (result.isLeft()) {
      result.fold((failure) => emit(WeatherError(failure)), (_) {});
      return;
    }

    final weather = result.getOrElse(() => throw Exception());
    _lastLat = weather.latitude;
    _lastLon = weather.longitude;

    final forecastResult = await getForecast(
      GetForecastParams(lat: weather.latitude, lon: weather.longitude),
    );

    forecastResult.fold(
      (failure) => emit(WeatherError(failure)),
      (forecast) => emit(
        WeatherLoaded(
          current: weather,
          hourly: const [],
          forecast: forecast,
          isCelsius: _isCelsius,
        ),
      ),
    );
  }

  Future<void> _onLoadWeatherByCoords(
    LoadWeatherByCoords event,
    Emitter<WeatherState> emit,
  ) async {
    emit(const WeatherLoading());

    final result = await getCurrentWeather(
      GetCurrentWeatherParams(lat: event.lat, lon: event.lon),
    );

    // ✅ Fixed — no nested async inside fold
    if (result.isLeft()) {
      result.fold((failure) => emit(WeatherError(failure)), (_) {});
      return;
    }

    final weather = result.getOrElse(() => throw Exception());
    _lastLat = event.lat;
    _lastLon = event.lon;

    final forecastResult = await getForecast(
      GetForecastParams(lat: event.lat, lon: event.lon),
    );

    forecastResult.fold(
      (failure) => emit(WeatherError(failure)),
      (forecast) => emit(
        WeatherLoaded(
          current: weather,
          hourly: const [],
          forecast: forecast,
          isCelsius: _isCelsius,
        ),
      ),
    );
  }

  Future<void> _onRefreshWeather(
    RefreshWeather event,
    Emitter<WeatherState> emit,
  ) async {
    final currentState = state;
    if (currentState is! WeatherLoaded) return;
    if (_lastLat == null || _lastLon == null) return;

    emit(WeatherRefreshing(currentState));

    final result = await getCurrentWeather(
      GetCurrentWeatherParams(lat: _lastLat!, lon: _lastLon!),
    );

    // ✅ Fixed — no nested async inside fold
    if (result.isLeft()) {
      emit(currentState);
      return;
    }

    final weather = result.getOrElse(() => throw Exception());

    final forecastResult = await getForecast(
      GetForecastParams(lat: _lastLat!, lon: _lastLon!),
    );

    forecastResult.fold(
      (failure) => emit(currentState),
      (forecast) => emit(
        WeatherLoaded(
          current: weather,
          hourly: currentState.hourly,
          forecast: forecast,
          isCelsius: _isCelsius,
        ),
      ),
    );
  }

  void _onToggleTemperatureUnit(
    ToggleTemperatureUnit event,
    Emitter<WeatherState> emit,
  ) {
    _isCelsius = !_isCelsius;
    final currentState = state;
    if (currentState is WeatherLoaded) {
      emit(currentState.copyWith(isCelsius: _isCelsius));
    }
  }
}