import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/date_helper.dart';
import '../../../../core/utils/unit_converter.dart';
import '../../../../core/utils/weather_helper.dart';
import '../../domain/entities/current_weather.dart';

class CurrentWeatherCard extends StatelessWidget {
  final CurrentWeather weather;
  final bool isCelsius;

  const CurrentWeatherCard({
    required this.weather,
    required this.isCelsius,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final tempDisplay = isCelsius
        ? '${weather.temperature.toStringAsFixed(0)}°'
        : '${UnitConverter.celsiusToFahrenheit(weather.temperature).toStringAsFixed(0)}°';

    final feelsLikeDisplay = isCelsius
        ? '${weather.feelsLike.toStringAsFixed(0)}°'
        : '${UnitConverter.celsiusToFahrenheit(weather.feelsLike).toStringAsFixed(0)}°';

    final tempMax = isCelsius
        ? '${weather.tempMax.toStringAsFixed(0)}°'
        : '${UnitConverter.celsiusToFahrenheit(weather.tempMax).toStringAsFixed(0)}°';

    final tempMin = isCelsius
        ? '${weather.tempMin.toStringAsFixed(0)}°'
        : '${UnitConverter.celsiusToFahrenheit(weather.tempMin).toStringAsFixed(0)}°';

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // ✅ Weather condition text at top
        Text(
          weather.weatherDescription.toUpperCase(),
          style: AppTextStyles.headline(color: AppColors.darkAccentWarm),
        ).animate().fadeIn(duration: 400.ms),

        const SizedBox(height: 16),

        // ✅ Weather Animation
        SizedBox(
          width: 120,
          height: 120,
          child: Lottie.asset(
            WeatherHelper.getLottieAsset(weather.weatherCode),
            repeat: true,
            errorBuilder: (context, error, stackTrace) {
              return Center(
                child: Text(
                  WeatherHelper.getWeatherEmoji(
                    weather.weatherCode,
                    DateHelper.isDaytime(weather.dt),
                  ),
                  style: const TextStyle(fontSize: 80),
                ),
              );
            },
          ),
        ).animate().fadeIn(duration: 500.ms, delay: 50.ms),

        const SizedBox(height: 20),

        // ✅ Huge temperature display
        Text(
          tempDisplay,
          style: AppTextStyles.displayTemp(color: textPrimary),
        ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0),

        const SizedBox(height: 16),

        // ✅ "Feels like" row with H/L temps
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkBgCard : AppColors.lightBgCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color:
                  isDark ? AppColors.darkCardBorder : AppColors.lightCardBorder,
              width: 0.5,
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Feels like',
                    style: AppTextStyles.bodySmall(color: textSecondary),
                  ),
                  Text(
                    feelsLikeDisplay,
                    style: AppTextStyles.bodySmall(color: textPrimary).copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.arrow_downward,
                        color: AppColors.tempLowColor,
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Low: $tempMin',
                        style: AppTextStyles.bodySmall(
                          color: AppColors.tempLowColor,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.arrow_upward,
                        color: AppColors.tempHighColor,
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'High: $tempMax',
                        style: AppTextStyles.bodySmall(
                          color: AppColors.tempHighColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ).animate().fadeIn(duration: 600.ms, delay: 150.ms),

        const SizedBox(height: 20),

        // ✅ "Next 2 hours forecast >" link
        GestureDetector(
          onTap: () {
            // Navigate to hourly forecast
          },
          child: Text(
            'Next 2 hours forecast >',
            style: AppTextStyles.bodySmall(
              color: AppColors.darkAccentWarm,
            ).copyWith(fontWeight: FontWeight.w600),
          ),
        ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
      ],
    );
  }
}
