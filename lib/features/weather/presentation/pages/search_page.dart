import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../bloc/search_bloc.dart';
import '../bloc/search_event.dart';
import '../bloc/search_state.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_event.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/shimmer_loader.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 16),
          SearchBarWidget(
            onChanged: (query) {
              context.read<SearchBloc>().add(SearchQueryChanged(query));
            },
            onClear: () {
              context.read<SearchBloc>().add(const SearchCleared());
            },
          ),
          Expanded(
            child: BlocBuilder<SearchBloc, SearchState>(
              builder: (context, state) {
                if (state is SearchInitial) {
                  return Center(
                    child: Text(
                      AppStrings.searchHint,
                      style: AppTextStyles.bodySmall(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                  );
                }

                if (state is SearchLoading) {
                  return ShimmerLoader(isDark: isDark);
                }

                if (state is SearchLoaded) {
                  return ListView.builder(
                    itemCount: state.results.length,
                    itemBuilder: (context, index) {
                      final city = state.results[index];
                      return ListTile(
                        leading: const Text(
                          '🌍',
                          style: TextStyle(fontSize: 24),
                        ),
                        title: Text(city.name),
                        subtitle: Text(city.country),
                        onTap: () {
                          context.read<WeatherBloc>().add(
                            LoadWeatherByCoords(lat: city.lat, lon: city.lon),
                          );
                          Navigator.pop(context);
                        },
                      );
                    },
                  );
                }

                if (state is SearchError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: AppTextStyles.bodySmall(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
