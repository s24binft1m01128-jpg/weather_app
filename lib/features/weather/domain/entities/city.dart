import 'package:equatable/equatable.dart';

class City extends Equatable {
  final String name;
  final String country;
  final double lat;
  final double lon;
  final String? state;

  const City({
    required this.name,
    required this.country,
    required this.lat,
    required this.lon,
    this.state,
  });

  @override
  List<Object?> get props => [name, country, lat, lon, state];
}
