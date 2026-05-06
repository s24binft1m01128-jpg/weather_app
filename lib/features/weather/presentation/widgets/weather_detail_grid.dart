import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../domain/entities/current_weather.dart';

import '../../../../core/utils/weather_helper.dart';

class WeatherDetailGrid extends StatelessWidget {
  final CurrentWeather weather;
  final bool isCelsius;

  const WeatherDetailGrid({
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

    // Calculate dew point
    final dewPoint =
        WeatherHelper.calculateDewPoint(weather.temperature, weather.humidity);

    // Get visibility in km
    final visibilityKm = weather.visibility / 1000;

    // Get rain probability from weather code
    final rainProb = WeatherHelper.getRainProbability(weather.weatherCode);

    // Details data: icon, value, label
    final detailsItems = [
      {
        'icon': Icons.water_drop,
        'value': '$rainProb%',
        'label': 'Precipitation',
      },
      {
        'icon': Icons.sunny,
        'value':
            '0', // UV Index usually comes from separate API call, showing 0 as placeholder
        'label': 'UV Index',
      },
      {
        'icon': Icons.thermostat_auto,
        'value': '${dewPoint.toStringAsFixed(1)}°',
        'label': 'Dew Point',
      },
      {
        'icon': Icons.cloud,
        'value': '${weather.clouds}%',
        'label': 'Cloud Cover',
      },
      {
        'icon': Icons.visibility,
        'value': '${visibilityKm.toStringAsFixed(1)} km',
        'label': 'Visibility',
      },
      {
        'icon': Icons.opacity,
        'value': '${weather.humidity}%',
        'label': 'Humidity',
      },
    ];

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
                'Details',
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
          const SizedBox(height: 16),

          // ✅ 2-column icon grid
          GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1,
            ),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: detailsItems.length,
            itemBuilder: (context, index) {
              final item = detailsItems[index];
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: cardBg.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: cardBorder.withValues(alpha: 0.5),
                    width: 0.5,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // ✅ Rounded square icon container
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.darkAccentWarm.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Icon(
                          item['icon'] as IconData,
                          color: AppColors.darkAccentWarm,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // ✅ Value (bold)
                    Text(
                      item['value'] as String,
                      style:
                          AppTextStyles.bodySmall(color: textPrimary).copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    // ✅ Label (small)
                    Text(
                      item['label'] as String,
                      style: AppTextStyles.label(color: textSecondary),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
                  .animate()
                  .fadeIn(delay: (index * 50).ms)
                  .slideY(begin: 0.1, end: 0);
            },
          ),
        ],
      ),
    ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2, end: 0);
  }
}
