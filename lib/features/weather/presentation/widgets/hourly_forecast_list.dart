import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/date_helper.dart';
import '../../../../core/utils/unit_converter.dart';
import '../../../../core/utils/weather_helper.dart';
import '../../domain/entities/hourly_weather.dart';

class HourlyForecastList extends StatelessWidget {
  final List<HourlyWeather> hourlyData;
  final bool isCelsius;

  const HourlyForecastList({
    required this.hourlyData,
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

    if (hourlyData.isEmpty) {
      return const SizedBox.shrink();
    }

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
          // ✅ Header with "72 Hours >" button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Hourly Forecast',
                style: AppTextStyles.headline(color: textPrimary),
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  '72 Hours >',
                  style: AppTextStyles.bodySmall(
                    color: AppColors.darkAccentWarm,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // ✅ Horizontal scrollable hourly forecast
          SizedBox(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.zero,
              itemCount: hourlyData.length.clamp(0, 24),
              itemBuilder: (context, index) {
                final hour = hourlyData[index];
                final isNow = index == 0;
                final timeLabel =
                    isNow ? 'Now' : DateHelper.formatTime(hour.dt);

                final tempDisplay = isCelsius
                    ? '${hour.temperature.toStringAsFixed(0)}°'
                    : '${UnitConverter.celsiusToFahrenheit(hour.temperature).toStringAsFixed(0)}°';

                final rainProb =
                    WeatherHelper.getRainProbability(hour.weatherCode);

                return Container(
                  width: 80,
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isNow
                        ? (isDark
                            ? AppColors.darkAccent.withValues(alpha: 0.2)
                            : AppColors.lightAccent.withValues(alpha: 0.15))
                        : cardBg.withValues(alpha: 0.5),
                    border: Border.all(
                      color: isNow
                          ? (isDark
                              ? AppColors.darkAccent
                              : AppColors.lightAccent)
                          : cardBorder.withValues(alpha: 0.5),
                      width: isNow ? 1.5 : 0.5,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // ✅ Time label
                      Text(
                        timeLabel,
                        style: AppTextStyles.label(
                          color: textSecondary,
                        ),
                      ),

                      // ✅ Weather icon
                      SizedBox(
                        width: 40,
                        height: 40,
                        child: Lottie.asset(
                          WeatherHelper.getLottieAsset(hour.weatherCode),
                          repeat: true,
                          errorBuilder: (context, error, stackTrace) {
                            return Text(
                              WeatherHelper.getWeatherEmoji(
                                hour.weatherCode,
                                DateHelper.isDaytime(hour.dt),
                              ),
                              style: const TextStyle(fontSize: 24),
                            );
                          },
                        ),
                      ),

                      // ✅ Temperature
                      Text(
                        tempDisplay,
                        style: AppTextStyles.bodySmall(color: textPrimary)
                            .copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      // ✅ Rain probability
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            '💧',
                            style: TextStyle(fontSize: 12),
                          ),
                          const SizedBox(width: 2),
                          Text(
                            '$rainProb%',
                            style: AppTextStyles.label(color: textSecondary),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
                    .animate()
                    .fadeIn(delay: (index * 50).ms)
                    .slideY(begin: 0.1, end: 0);
              },
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0);
  }
}
