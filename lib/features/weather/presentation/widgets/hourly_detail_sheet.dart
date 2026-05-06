import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/date_helper.dart';
import '../../../../core/utils/unit_converter.dart';
import '../../../../core/utils/weather_helper.dart';
import '../../domain/entities/hourly_weather.dart';

class HourlyDetailSheet extends StatelessWidget {
  final HourlyWeather hour;
  final bool isCelsius;

  const HourlyDetailSheet({
    required this.hour,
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

    final tempDisplay = isCelsius
        ? '${hour.temperature.toStringAsFixed(1)}°C'
        : '${UnitConverter.celsiusToFahrenheit(hour.temperature).toStringAsFixed(1)}°F';

    final feelsLike = isCelsius
        ? '${hour.temperature.toStringAsFixed(1)}°C'
        : '${UnitConverter.celsiusToFahrenheit(hour.temperature).toStringAsFixed(1)}°F';

    final windMph = hour.windSpeed * 2.237;
    final rainProb = hour.precipitationProbability;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.darkBgPrimary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: textSecondary.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header with time and icon
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateHelper.formatTime(hour.dt),
                          style: AppTextStyles.displayCity(color: textPrimary),
                        ),
                        Text(
                          DateHelper.formatDate(hour.dt),
                          style: AppTextStyles.bodySmall(color: textSecondary),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      WeatherHelper.getWeatherEmoji(
                        hour.weatherCode,
                        DateHelper.isDaytime(hour.dt),
                      ),
                      style: const TextStyle(fontSize: 48),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Temperature
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.darkCardBorder.withValues(alpha: 0.5),
                      width: 0.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Temperature',
                        style: AppTextStyles.bodySmall(color: textSecondary),
                      ),
                      Text(
                        tempDisplay,
                        style: AppTextStyles.headline(color: textPrimary),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Feels Like
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.darkCardBorder.withValues(alpha: 0.5),
                      width: 0.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Feels Like',
                        style: AppTextStyles.bodySmall(color: textSecondary),
                      ),
                      Text(
                        feelsLike,
                        style: AppTextStyles.headline(color: textPrimary),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Description
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.darkCardBorder.withValues(alpha: 0.5),
                      width: 0.5,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Conditions',
                        style: AppTextStyles.bodySmall(color: textSecondary),
                      ),
                      Text(
                        WeatherHelper.getConditionLabel(hour.weatherCode),
                        style: AppTextStyles.headline(color: textPrimary),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Wind Speed & Direction
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: cardBg,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color:
                                AppColors.darkCardBorder.withValues(alpha: 0.5),
                            width: 0.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Wind Speed',
                              style: AppTextStyles.label(color: textSecondary),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${windMph.toStringAsFixed(1)} mph',
                              style: AppTextStyles.bodySmall(color: textPrimary)
                                  .copyWith(fontWeight: FontWeight.w600),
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
                          color: cardBg,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color:
                                AppColors.darkCardBorder.withValues(alpha: 0.5),
                            width: 0.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Humidity',
                              style: AppTextStyles.label(color: textSecondary),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${hour.humidity}%',
                              style: AppTextStyles.bodySmall(color: textPrimary)
                                  .copyWith(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Rain Probability & Humidity
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: cardBg,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color:
                                AppColors.darkCardBorder.withValues(alpha: 0.5),
                            width: 0.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Precipitation',
                              style: AppTextStyles.label(color: textSecondary),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '$rainProb%',
                              style: AppTextStyles.bodySmall(color: textPrimary)
                                  .copyWith(fontWeight: FontWeight.w600),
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
                          color: cardBg,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color:
                                AppColors.darkCardBorder.withValues(alpha: 0.5),
                            width: 0.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Humidity',
                              style: AppTextStyles.label(color: textSecondary),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${hour.humidity}%',
                              style: AppTextStyles.bodySmall(color: textPrimary)
                                  .copyWith(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    ).animate().slideY(begin: 0.3, end: 0);
  }
}
