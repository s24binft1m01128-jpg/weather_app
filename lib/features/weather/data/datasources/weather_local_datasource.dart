import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/current_weather_model.dart';

abstract class WeatherLocalDataSource {
  Future<void> cacheCurrentWeather(CurrentWeatherModel weather);

  Future<CurrentWeatherModel> getCachedCurrentWeather();

  Future<void> clearCache();
}

class WeatherLocalDataSourceImpl implements WeatherLocalDataSource {
  WeatherLocalDataSourceImpl({required Box<dynamic> weatherBox})
    : _weatherBox = weatherBox;

  final Box<dynamic> _weatherBox;

  static const String _weatherKey = 'current_weather';
  static const String _timestampKey = 'weather_timestamp';
  static const int _cacheExpirationMinutes = 30;

  @override
  Future<void> cacheCurrentWeather(CurrentWeatherModel weather) async {
    try {
      final jsonString = jsonEncode(weather.toJson());
      await _weatherBox.put(_weatherKey, jsonString);
      await _weatherBox.put(
        _timestampKey,
        DateTime.now().millisecondsSinceEpoch,
      );
    } catch (e) {
      throw CacheException('Failed to cache weather: $e');
    }
  }

  @override
  Future<CurrentWeatherModel> getCachedCurrentWeather() async {
    try {
      final cachedJson = _weatherBox.get(_weatherKey) as String?;
      final cachedTimestamp = _weatherBox.get(_timestampKey) as int?;

      if (cachedJson == null) {
        throw CacheException('No cached weather found');
      }

      if (cachedTimestamp != null) {
        final now = DateTime.now().millisecondsSinceEpoch;
        final cacheAgeMinutes = (now - cachedTimestamp) ~/ (1000 * 60);
        if (cacheAgeMinutes > _cacheExpirationMinutes) {
          throw CacheException('Cached weather expired');
        }
      }

      final json = jsonDecode(cachedJson) as Map<String, dynamic>;
      return CurrentWeatherModel.fromJson(json);
    } catch (e) {
      if (e is CacheException) {
        rethrow;
      }
      throw CacheException('Failed to retrieve cached weather: $e');
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      await _weatherBox.delete(_weatherKey);
      await _weatherBox.delete(_timestampKey);
    } catch (e) {
      throw CacheException('Failed to clear cache: $e');
    }
  }
}
