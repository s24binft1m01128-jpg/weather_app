import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure() : super('No internet connection');
}

class LocationFailure extends Failure {
  const LocationFailure(super.message);
}

class NotFoundFailure extends Failure {
  final String city;

  const NotFoundFailure(this.city) : super('City not found: $city');

  @override
  List<Object?> get props => [city, message];
}
