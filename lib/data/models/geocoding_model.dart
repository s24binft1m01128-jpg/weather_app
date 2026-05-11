class GeocodingResult {
  final String name;
  final String country;
  final String? state;
  final double lat;
  final double lon;

  GeocodingResult({
    required this.name,
    required this.country,
    this.state,
    required this.lat,
    required this.lon,
  });

  String get displayName {
    if (state != null && state!.isNotEmpty) {
      return '$name, $state, $country';
    }
    return '$name, $country';
  }

  String get searchValue {
    if (state != null && state!.isNotEmpty) {
      return '$name, $state';
    }
    return '$name, $country';
  }

  factory GeocodingResult.fromJson(Map<String, dynamic> json) {
    return GeocodingResult(
      name: json['name'] ?? 'Unknown',
      country: json['country'] ?? '',
      state: json['state'],
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'country': country,
        'state': state,
        'lat': lat,
        'lon': lon,
      };
}
