import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/weather_helper.dart';
import '../../domain/entities/current_weather.dart';

class WindAndPressureSection extends StatelessWidget {
  final CurrentWeather weather;
  final bool isCelsius;

  const WindAndPressureSection({
    required this.weather,
    required this.isCelsius,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final cardBg = isDark ? AppColors.darkBgCard : AppColors.lightBgCard;
    final cardBorder =
        isDark ? AppColors.darkCardBorder : AppColors.lightCardBorder;

    // Convert m/s to mph for display
    final windMph = weather.windSpeed * 2.237;
    final beaufortScale = WeatherHelper.getBeaufortScale(weather.windSpeed);
    final windDirection = WeatherHelper.getWindDirection(weather.windDeg);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cardBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✅ Header with "More >" button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Wind & Pressure',
                style: AppTextStyles.headline(color: textPrimary),
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'More >',
                  style: AppTextStyles.bodySmall(
                    color: AppColors.darkAccentWarm,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // ✅ Large wind speed display
          Center(
            child: Column(
              children: [
                const Text(
                  '💨',
                  style: TextStyle(fontSize: 48),
                ).animate().fadeIn().scaleXY(begin: 0.8, end: 1),
                const SizedBox(height: 12),
                Text(
                  '${windMph.toStringAsFixed(1)} mph',
                  style: AppTextStyles.displayTemp(color: textPrimary),
                ).animate().fadeIn(delay: 100.ms),
                const SizedBox(height: 4),
                Text(
                  beaufortScale,
                  style: AppTextStyles.bodySmall(color: textSecondary),
                ).animate().fadeIn(delay: 150.ms),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // ✅ 2-column row: Pressure + Wind Direction
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardBg.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: cardBorder.withValues(alpha: 0.5),
                      width: 0.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pressure',
                        style: AppTextStyles.bodySmall(color: textSecondary),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${weather.pressure} mbar',
                        style: AppTextStyles.headline(color: textPrimary),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardBg.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: cardBorder.withValues(alpha: 0.5),
                      width: 0.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Wind Direction',
                        style: AppTextStyles.bodySmall(color: textSecondary),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        windDirection,
                        style: AppTextStyles.headline(color: textPrimary),
                      ),
                      Text(
                        '${weather.windDeg.toStringAsFixed(0)}°',
                        style: AppTextStyles.bodySmall(color: textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0);
  }
}
