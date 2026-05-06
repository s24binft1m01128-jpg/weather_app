import 'package:weather_app/features/weather/domain/entities/current_weather.dart';

class CurrentWeatherModel extends CurrentWeather {
  const CurrentWeatherModel({
    required super.cityName,
    required super.country,
    required super.latitude,
    required super.longitude,
    required super.temperature,
    required super.feelsLike,
    required super.tempMin,
    required super.tempMax,
    required super.humidity,
    required super.windSpeed,
    required super.windDeg,
    required super.visibility,
    required super.pressure,
    required super.weatherCode,
    required super.weatherDescription,
    required super.icon,
    required super.sunrise,
    required super.sunset,
    required super.dt,
    super.clouds = 0,           // ✅ Added
    super.rainLastHour = 0.0,   // ✅ Added
  });

  factory CurrentWeatherModel.fromJson(Map<String, dynamic> json) {
    final coord = json['coord'] as Map<String, dynamic>? ?? {};
    final main = json['main'] as Map<String, dynamic>;
    final wind = json['wind'] as Map<String, dynamic>;
    final sys = json['sys'] as Map<String, dynamic>;
    final weatherList = (json['weather'] as List).cast<Map<String, dynamic>>();

    // ✅ Parse clouds
    final cloudsMap = json['clouds'] as Map<String, dynamic>?;
    final cloudsAll = cloudsMap?['all'] as int? ?? 0;

    // ✅ Parse rain (may not exist if not raining)
    final rainMap = json['rain'] as Map<String, dynamic>?;
    final rainLastHour = (rainMap?['1h'] as num?)?.toDouble() ?? 0.0;

    return CurrentWeatherModel(
      cityName: json['name'] as String? ?? 'Unknown',
      country: sys['country'] as String? ?? '',
      latitude: (coord['lat'] as num?)?.toDouble() ?? 0.0,
      longitude: (coord['lon'] as num?)?.toDouble() ?? 0.0,
      temperature: (main['temp'] as num?)?.toDouble() ?? 0.0,
      feelsLike: (main['feels_like'] as num?)?.toDouble() ?? 0.0,
      tempMin: (main['temp_min'] as num?)?.toDouble() ?? 0.0,
      tempMax: (main['temp_max'] as num?)?.toDouble() ?? 0.0,
      humidity: main['humidity'] as int? ?? 0,
      windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0.0,
      windDeg: (wind['deg'] as num?)?.toDouble() ?? 0.0,
      visibility: (json['visibility'] as num?)?.toDouble() ?? 10000.0,
      pressure: main['pressure'] as int? ?? 0,
      weatherCode: weatherList.isNotEmpty
          ? weatherList.first['id'] as int? ?? 800
          : 800,
      weatherDescription: weatherList.isNotEmpty
          ? weatherList.first['description'] as String? ?? 'Clear'
          : 'Clear',
      icon: weatherList.isNotEmpty
          ? weatherList.first['icon'] as String? ?? '01d'
          : '01d',
      sunrise: DateTime.fromMillisecondsSinceEpoch(
        ((sys['sunrise'] as int?) ?? 0) * 1000,
        isUtc: true,
      ),
      sunset: DateTime.fromMillisecondsSinceEpoch(
        ((sys['sunset'] as int?) ?? 0) * 1000,
        isUtc: true,
      ),
      dt: DateTime.fromMillisecondsSinceEpoch(
        ((json['dt'] as int?) ?? 0) * 1000,
        isUtc: true,
      ),
      clouds: cloudsAll,        // ✅ Added
      rainLastHour: rainLastHour, // ✅ Added
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': cityName,
      'coord': {'lat': latitude, 'lon': longitude},
      'sys': {
        'country': country,
        'sunrise': (sunrise.millisecondsSinceEpoch / 1000).toInt(),
        'sunset': (sunset.millisecondsSinceEpoch / 1000).toInt(),
      },
      'main': {
        'temp': temperature,
        'feels_like': feelsLike,
        'temp_min': tempMin,
        'temp_max': tempMax,
        'humidity': humidity,
        'pressure': pressure,
      },
      'wind': {'speed': windSpeed, 'deg': windDeg},
      'visibility': visibility,
      'weather': [
        {'id': weatherCode, 'description': weatherDescription, 'icon': icon},
      ],
      'dt': (dt.millisecondsSinceEpoch / 1000).toInt(),
      'clouds': {'all': clouds},           // ✅ Added
      'rain': {'1h': rainLastHour},        // ✅ Added
    };
  }

  CurrentWeather toEntity() => this;
}