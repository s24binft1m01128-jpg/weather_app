import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/date_helper.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_state.dart';
import '../widgets/animated_background.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<WeatherBloc, WeatherState>(
      builder: (context, state) {
        if (state is! WeatherLoaded) {
          return Scaffold(
            appBar: AppBar(title: const Text(AppStrings.details)),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        final isDay = DateHelper.isDaytime(state.current.dt);

        return Scaffold(
          body: AnimatedBackground(
            weatherCode: state.current.weatherCode,
            isDay: isDay,
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  floating: true,
                  backgroundColor: Colors.transparent,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go('/');
                      }
                    },
                  ),
                  title: const Text(AppStrings.details),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _DetailSection(
                          title: 'Conditions',
                          isDark: isDark,
                          children: [
                            _DetailItem(
                              label: AppStrings.humidity,
                              value: '${state.current.humidity}%',
                              isDark: isDark,
                            ),
                            _DetailItem(
                              label: AppStrings.pressure,
                              value:
                                  '${state.current.pressure.toStringAsFixed(0)} hPa',
                              isDark: isDark,
                            ),
                            _DetailItem(
                              label: AppStrings.visibility,
                              value:
                                  '${(state.current.visibility / 1000).toStringAsFixed(1)} km',
                              isDark: isDark,
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        _DetailSection(
                          title: 'Wind',
                          isDark: isDark,
                          children: [
                            _DetailItem(
                              label: AppStrings.windSpeed,
                              value:
                                  '${state.current.windSpeed.toStringAsFixed(1)} m/s',
                              isDark: isDark,
                            ),
                            _DetailItem(
                              label: AppStrings.windDirection,
                              value:
                                  '${state.current.windDeg.toStringAsFixed(0)}°',
                              isDark: isDark,
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        _DetailSection(
                          title: 'Sunrise & Sunset',
                          isDark: isDark,
                          children: [
                            _DetailItem(
                              label: 'Sunrise',
                              value: DateHelper.formatTime(
                                state.current.sunrise,
                              ),
                              isDark: isDark,
                            ),
                            _DetailItem(
                              label: 'Sunset',
                              value: DateHelper.formatTime(
                                state.current.sunset,
                              ),
                              isDark: isDark,
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final bool isDark;

  const _DetailSection({
    required this.title,
    required this.children,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.headline(
            color: isDark
                ? AppColors.darkTextPrimary
                : AppColors.lightTextPrimary,
          ),
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }
}

class _DetailItem extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _DetailItem({
    required this.label,
    required this.value,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodySmall(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyLarge(
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
            ),
          ),
        ],
      ),
    );
  }
}