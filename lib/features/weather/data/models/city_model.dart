

import 'package:weather_app/features/weather/domain/entities/city.dart';

class CityModel extends City {
  const CityModel({
    required super.name,
    required super.country,
    required super.lat,
    required super.lon,
    super.state,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      name: json['name'] as String? ?? 'Unknown',
      country: json['country'] as String? ?? '',
      lat: (json['lat'] as num?)?.toDouble() ?? 0.0,
      lon: (json['lon'] as num?)?.toDouble() ?? 0.0,
      state: json['state'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'country': country,
      'lat': lat,
      'lon': lon,
      'state': state,
    };
  }

  City toEntity() {
    return City(name: name, country: country, lat: lat, lon: lon, state: state);
  }
}
