import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/date_helper.dart';
import '../../../../core/utils/unit_converter.dart';
import '../../../../core/utils/weather_helper.dart';
import '../../domain/entities/forecast.dart';

class DailyForecastTile extends StatelessWidget {
  final ForecastDay day;
  final bool isCelsius;
  final int index;

  const DailyForecastTile({
    required this.day,
    required this.isCelsius,
    this.index = 0,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final minTemp = isCelsius
        ? day.tempMin.toStringAsFixed(0)
        : UnitConverter.celsiusToFahrenheit(day.tempMin).toStringAsFixed(0);
    final maxTemp = isCelsius
        ? day.tempMax.toStringAsFixed(0)
        : UnitConverter.celsiusToFahrenheit(day.tempMax).toStringAsFixed(0);

    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final cardColor = isDark ? AppColors.darkBgCard : AppColors.lightBgCard;
    final borderColor =
        isDark ? AppColors.darkCardBorder : AppColors.lightCardBorder;

    final isToday = DateHelper.isToday(day.date);

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: isToday ? cardColor.withValues(alpha: 0.15) : cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: 0.5),
          ),
          child: Row(
            children: [
              // ✅ Day name + Date (Left, 2 lines)
              SizedBox(
                width: 60,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isToday ? 'Today' : DateHelper.formatShortDay(day.date),
                      style:
                          AppTextStyles.bodySmall(color: textPrimary).copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      DateHelper.formatDateShort(day.date),
                      style: AppTextStyles.label(color: textSecondary),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // ✅ Weather icon (Middle-Left)
              SizedBox(
                width: 40,
                height: 40,
                child: Lottie.asset(
                  WeatherHelper.getLottieAsset(day.weatherCode),
                  repeat: true,
                  errorBuilder: (context, error, stackTrace) {
                    return Text(
                      WeatherHelper.getWeatherEmoji(day.weatherCode, true),
                      style: const TextStyle(fontSize: 28),
                    );
                  },
                ),
              ),

              const SizedBox(width: 12),

              // ✅ Description (Middle)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getDescription(day.weatherCode),
                      style: AppTextStyles.bodySmall(color: textPrimary),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _getDetailDescription(day.weatherCode),
                      style: AppTextStyles.label(color: textSecondary),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // ✅ Temperature (Right)
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Low temp in blue
                  Row(
                    children: [
                      const Icon(
                        Icons.arrow_downward,
                        color: AppColors.tempLowColor,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        minTemp,
                        style: AppTextStyles.bodySmall(
                          color: AppColors.tempLowColor,
                        ).copyWith(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  // High temp in orange-red
                  Row(
                    children: [
                      const Icon(
                        Icons.arrow_upward,
                        color: AppColors.tempHighColor,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        maxTemp,
                        style: AppTextStyles.bodySmall(
                          color: AppColors.tempHighColor,
                        ).copyWith(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(width: 8),

              // ✅ Arrow ">" (Far Right)
              Icon(
                Icons.chevron_right,
                color: textSecondary,
              ),
            ],
          ),
        ),
        // ✅ Subtle divider
        if (index < 14) // Don't show divider after last item
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            height: 0.5,
            color: borderColor.withValues(alpha: 0.3),
          ),
      ],
    ).animate().fadeIn(delay: (index * 50).ms).slideX(begin: -0.1, end: 0);
  }

  String _getDescription(int code) {
    if (code >= 200 && code < 300) return 'Thunderstorm';
    if (code >= 300 && code < 400) return 'Drizzle';
    if (code >= 500 && code < 600) return 'Rainy';
    if (code >= 600 && code < 700) return 'Snowy';
    if (code >= 700 && code < 800) return 'Foggy';
    if (code == 800) return 'Clear Sky';
    if (code == 801) return 'Few Clouds';
    if (code == 802) return 'Scattered Clouds';
    if (code >= 803) return 'Overcast';
    return 'Unknown';
  }

  String _getDetailDescription(int code) {
    if (code >= 200 && code < 300) return 'Heavy';
    if (code >= 300 && code < 400) return 'Mist';
    if (code >= 500 && code < 600) return 'Rain';
    if (code >= 600 && code < 700) return 'Snow';
    if (code >= 700 && code < 800) return 'Fog';
    if (code == 800) return 'Sunny';
    if (code == 801) return 'Mostly Clear';
    if (code == 802) return 'Partly Cloudy';
    if (code >= 803) return 'Cloudy';
    return 'Unknown';
  }
}
