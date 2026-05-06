import 'package:weather_app/features/weather/domain/entities/forecast.dart';

class ForecastDayModel extends ForecastDay {
  const ForecastDayModel({
    required super.date,
    required super.tempMin,
    required super.tempMax,
    required super.weatherCode,
    required super.weatherDescription,
    required super.humidity,
    required super.windSpeed,
    required super.precipitationProbability,
  });

  ForecastDay toEntity() {
    return ForecastDay(
      date: date,
      tempMin: tempMin,
      tempMax: tempMax,
      weatherCode: weatherCode,
      weatherDescription: weatherDescription,
      humidity: humidity,
      windSpeed: windSpeed,
      precipitationProbability: precipitationProbability,
    );
  }
}

class ForecastModel extends Forecast {
  const ForecastModel({required super.days});

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    final Map<String, List<Map<String, dynamic>>> groupedByDay = {};

    final List<dynamic> list = json['list'] as List<dynamic>? ?? [];

    for (final item in list) {
      final forecast = item as Map<String, dynamic>;
      final dt = DateTime.fromMillisecondsSinceEpoch(
        (forecast['dt'] as int) * 1000,
        isUtc: true,
      );
      final dayKey =
          '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';

      if (!groupedByDay.containsKey(dayKey)) {
        groupedByDay[dayKey] = [];
      }
      groupedByDay[dayKey]!.add(forecast);
    }

    final days = <ForecastDayModel>[];
    for (final entry in groupedByDay.entries) {
      final forecasts = entry.value;
      if (forecasts.isEmpty) continue;

      final first = forecasts.first;
      double tempMin = (first['main']['temp_min'] as num?)?.toDouble() ?? 0.0;
      double tempMax = (first['main']['temp_max'] as num?)?.toDouble() ?? 0.0;

      for (final forecast in forecasts) {
        final min = (forecast['main']['temp_min'] as num?)?.toDouble() ?? 0.0;
        final max = (forecast['main']['temp_max'] as num?)?.toDouble() ?? 0.0;
        if (min < tempMin) tempMin = min;
        if (max > tempMax) tempMax = max;
      }

      final noonIndex = forecasts.indexWhere((f) {
        final hour = DateTime.fromMillisecondsSinceEpoch(
          (f['dt'] as int) * 1000,
          isUtc: true,
        ).hour;
        return hour >= 11 && hour <= 13;
      });

      final midIndex = noonIndex >= 0 ? noonIndex : forecasts.length ~/ 2;
      final midForecast = forecasts[midIndex];

      final List<int> humidities = [];
      final List<double> windSpeeds = [];
      double totalPop = 0;
      int popCount = 0;

      for (final forecast in forecasts) {
        humidities.add(forecast['main']['humidity'] as int? ?? 0);
        windSpeeds.add((forecast['wind']['speed'] as num?)?.toDouble() ?? 0.0);
        totalPop += (forecast['pop'] as num?)?.toDouble() ?? 0.0;
        popCount++;
      }

      final avgHumidity = humidities.isEmpty
          ? 0
          : (humidities.reduce((a, b) => a + b) / humidities.length).toInt();
      final avgWindSpeed = windSpeeds.isEmpty
          ? 0.0
          : windSpeeds.reduce((a, b) => a + b) / windSpeeds.length;
      final avgPop = popCount > 0 ? totalPop / popCount : 0.0;

      days.add(
        ForecastDayModel(
          date: DateTime.fromMillisecondsSinceEpoch(
            (midForecast['dt'] as int) * 1000,
            isUtc: true,
          ),
          tempMin: tempMin,
          tempMax: tempMax,
          weatherCode: midForecast['weather'][0]['id'] as int? ?? 800,
          weatherDescription:
              midForecast['weather'][0]['description'] as String? ?? 'Clear',
          humidity: avgHumidity,
          windSpeed: avgWindSpeed,
          precipitationProbability: avgPop,
        ),
      );
    }

    return ForecastModel(days: days);
  }

  /// Converts model to JSON for caching.
  Map<String, dynamic> toJson() {
    return {
      'list': days
          .map(
            (day) => {
              'dt': (day.date.millisecondsSinceEpoch / 1000).toInt(),
              'main': {
                'temp_min': day.tempMin,
                'temp_max': day.tempMax,
                'humidity': day.humidity,
                'pressure': 1013,
              },
              'wind': {'speed': day.windSpeed},
              'weather': [
                {'id': day.weatherCode, 'description': day.weatherDescription},
              ],
              'pop': day.precipitationProbability,
            },
          )
          .toList(),
    };
  }

  /// Converts model to domain entity (already same type via extension).
  Forecast toEntity() => this;
}
