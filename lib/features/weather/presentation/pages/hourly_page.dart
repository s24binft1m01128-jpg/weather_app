import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/date_helper.dart';
import '../../../../core/utils/unit_converter.dart';
import '../../../../core/utils/weather_helper.dart';
import '../../domain/entities/hourly_weather.dart';

class HourlyPage extends StatelessWidget {
  final List<HourlyWeather> hourlyData;
  final bool isCelsius;

  const HourlyPage({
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

    return Scaffold(
      backgroundColor: AppColors.darkBgPrimary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text(
          '72 Hour Forecast',
          style: AppTextStyles.headline(color: textPrimary),
        ),
      ),
      body: hourlyData.isEmpty
          ? Center(
              child: Text(
                'No hourly data available',
                style: AppTextStyles.headline(color: textPrimary),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: hourlyData.length,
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
                final windMph = hour.windSpeed * 2.237;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isNow ? cardBg.withValues(alpha: 0.2) : cardBg,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isNow
                          ? AppColors.darkAccent
                          : cardBorder.withValues(alpha: 0.5),
                      width: isNow ? 1.5 : 0.5,
                    ),
                  ),
                  child: Row(
                    children: [
                      // Time
                      SizedBox(
                        width: 80,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              timeLabel,
                              style: AppTextStyles.bodySmall(
                                      color: textPrimary)
                                  .copyWith(fontWeight: FontWeight.w600),
                            ),
                            if (isNow)
                              Text(
                                'Current',
                                style: AppTextStyles.label(
                                    color: AppColors.darkAccent),
                              ),
                          ],
                        ),
                      ),

                      // Icon
                      SizedBox(
                        width: 40,
                        child: Text(
                          WeatherHelper.getWeatherEmoji(hour.weatherCode,
                              DateHelper.isDaytime(hour.dt)),
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Description & Temp
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              WeatherHelper.getConditionLabel(
                                  hour.weatherCode),
                              style:
                                  AppTextStyles.bodySmall(color: textPrimary),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              tempDisplay,
                              style: AppTextStyles.bodySmall(
                                  color: textSecondary),
                            ),
                          ],
                        ),
                      ),

                      // Wind & Rain
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                '💨',
                                style: TextStyle(fontSize: 14),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${windMph.toStringAsFixed(1)}mph',
                                style:
                                    AppTextStyles.label(color: textSecondary),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                '💧',
                                style: TextStyle(fontSize: 14),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '$rainProb%',
                                style:
                                    AppTextStyles.label(color: textSecondary),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: (index * 30).ms).slideX(begin: 0.1, end: 0);
              },
            ),
    );
  }
}
