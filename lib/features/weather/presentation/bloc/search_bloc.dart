import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/city.dart';
import '../../domain/usecases/get_city_weather.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final GetCityWeather getCityWeather;

  SearchBloc({required this.getCityWeather}) : super(const SearchInitial()) {
    on<SearchQueryChanged>(
      _onSearchQueryChanged,
      transformer: (events, handler) => events
          .debounceTime(const Duration(milliseconds: 400))
          .asyncExpand(
            handler as Stream<SearchQueryChanged>? Function(SearchEvent event),
          ),
    );
    on<SearchCleared>(_onSearchCleared);
  }

  Future<void> _onSearchQueryChanged(
    SearchQueryChanged event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(const SearchInitial());
      return;
    }

    if (event.query.length < 2) {
      emit(const SearchInitial());
      return;
    }

    emit(const SearchLoading());

    final result = await getCityWeather(
      GetCityWeatherParams(cityName: event.query),
    );

    result.fold((failure) => emit(SearchError(failure.message)), (weather) {
      emit(
        SearchLoaded([
          City(
            name: weather.cityName,
            country: weather.country,
            lat: weather.latitude,
            lon: weather.longitude,
          ),
        ]),
      );
    });
  }

  Future<void> _onSearchCleared(
    SearchCleared event,
    Emitter<SearchState> emit,
  ) async {
    emit(const SearchInitial());
  }
}

extension on Stream<SearchEvent> {
  Stream<SearchEvent> debounceTime(Duration duration) {
    return asyncExpand((event) {
      return Future.delayed(duration, () => event).asStream();
    });
  }
}
