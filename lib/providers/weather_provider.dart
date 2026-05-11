import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/weather_model.dart';
import '../data/models/geocoding_model.dart';
import '../data/services/weather_service.dart';
import '../core/utils.dart';

// Weather Service Provider (Singleton)
final weatherServiceProvider = Provider<WeatherService>((ref) {
  return WeatherService();
});

// Current City Provider - tracks the user's selected city
final currentCityProvider = StateProvider<String>((ref) {
  return 'London'; // Default city
});

// Settings Providers
final temperatureUnitProvider = StateProvider<bool>((ref) {
  return false; // false = Celsius, true = Fahrenheit
});

final speedUnitProvider = StateProvider<bool>((ref) {
  return false; // false = kph, true = mph
});

// Weather Data Providers
final weatherProvider =
    FutureProvider.family<WeatherModel, String>((ref, city) async {
  final service = ref.watch(weatherServiceProvider);
  try {
    debugSuccess('Fetching weather for $city');
    final weather = await service.getCurrentWeather(city);
    debugSuccess('Weather loaded: ${weather.fullCityName}');
    return weather;
  } catch (e) {
    debugError('Failed to fetch weather', stackTrace: StackTrace.current);
    throw WeatherException('Failed to load weather: ${e.toString()}');
  }
});

// Forecast Provider
final forecastProvider =
    FutureProvider.family<List<ForecastDay>, String>((ref, city) async {
  final service = ref.watch(weatherServiceProvider);
  try {
    debugSuccess('Fetching forecast for $city');
    final forecast = await service.getForecast(city);
    debugSuccess('Forecast loaded: ${forecast.length} days');
    return forecast;
  } catch (e) {
    debugError('Failed to fetch forecast');
    throw WeatherException('Failed to load forecast: ${e.toString()}');
  }
});

// Recent Searches Provider
final recentSearchesProvider = FutureProvider<List<String>>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getStringList('recent_searches') ?? [];
});

// Geocoding/Autocomplete Provider
final geocodingProvider =
    FutureProvider.family<List<GeocodingResult>, String>((ref, query) async {
  if (query.trim().isEmpty) return [];

  final service = ref.watch(weatherServiceProvider);
  try {
    debugSuccess('Searching cities for: $query');
    final results = await service.searchCities(query);
    debugSuccess('Found ${results.length} cities');
    return results;
  } catch (e) {
    debugError('Failed to search cities: $e');
    return [];
  }
});

// Add/Search Provider - validates city and adds to recent searches
final addSearchProvider =
    FutureProvider.family<WeatherModel, String>((ref, city) async {
  final service = ref.watch(weatherServiceProvider);

  try {
    // Validate city by fetching weather
    final weather = await service.getCurrentWeather(city);

    // Update current city
    ref.read(currentCityProvider.notifier).state = city;

    // Save to recent searches
    final prefs = await SharedPreferences.getInstance();
    final recent = prefs.getStringList('recent_searches') ?? [];

    // Remove if already exists and add to front
    recent.removeWhere((s) => s.toLowerCase() == city.toLowerCase());
    recent.insert(0, city);

    // Keep only last 10 searches
    if (recent.length > 10) {
      recent.removeRange(10, recent.length);
    }

    await prefs.setStringList('recent_searches', recent);

    // Invalidate recent searches to refresh UI
    ref.invalidate(recentSearchesProvider);

    debugSuccess('City added to recent searches: $city');
    return weather;
  } catch (e) {
    debugError('Failed to add search: $e');
    rethrow;
  }
});
