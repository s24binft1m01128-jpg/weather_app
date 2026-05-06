import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/date_helper.dart';
import '../../../../core/utils/unit_converter.dart';
import '../../../../core/utils/weather_helper.dart';
import '../../domain/entities/forecast.dart';

class ForecastPage extends StatefulWidget {
  final Forecast forecast;
  final bool isCelsius;

  const ForecastPage({
    required this.forecast,
    required this.isCelsius,
    super.key,
  });

  @override
  State<ForecastPage> createState() => _ForecastPageState();
}

class _ForecastPageState extends State<ForecastPage> {
  int? _expandedIndex;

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
          '15 Day Forecast',
          style: AppTextStyles.headline(color: textPrimary),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: widget.forecast.days.length,
        itemBuilder: (context, index) {
          final day = widget.forecast.days[index];
          final isExpanded = _expandedIndex == index;
          final isToday = DateHelper.isToday(day.date);

          final minTemp = widget.isCelsius
              ? day.tempMin.toStringAsFixed(0)
              : UnitConverter.celsiusToFahrenheit(day.tempMin)
                  .toStringAsFixed(0);
          final maxTemp = widget.isCelsius
              ? day.tempMax.toStringAsFixed(0)
              : UnitConverter.celsiusToFahrenheit(day.tempMax)
                  .toStringAsFixed(0);

              return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: isExpanded ? cardBg.withValues(alpha: 0.15) : cardBg,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isExpanded
                          ? AppColors.darkAccentWarm
                          : cardBorder.withValues(alpha: 0.5),
                      width: isExpanded ? 1.5 : 0.5,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _expandedIndex = isExpanded ? null : index;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                // Day & Date
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        isToday
                                            ? 'Today'
                                            : DateHelper.formatShortDay(
                                                day.date),
                                        style: AppTextStyles.bodySmall(
                                                color: textPrimary)
                                            .copyWith(
                                                fontWeight: FontWeight.w600),
                                      ),
                                      Text(
                                        DateHelper.formatDateShort(day.date),
                                        style: AppTextStyles.label(
                                            color: textSecondary),
                                      ),
                                    ],
                                  ),
                                ),

                                // Icon
                                SizedBox(
                                  width: 40,
                                  child: Text(
                                    WeatherHelper.getWeatherEmoji(
                                        day.weatherCode, true),
                                    style: const TextStyle(fontSize: 28),
                                  ),
                                ),

                                const SizedBox(width: 12),

                                // Description
                                Expanded(
                                  child: Text(
                                    WeatherHelper.getConditionLabel(
                                        day.weatherCode),
                                    style: AppTextStyles.bodySmall(
                                        color: textSecondary),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),

                                const SizedBox(width: 12),

                                // Temps
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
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
                                          style: AppTextStyles.label(
                                              color: AppColors.tempLowColor),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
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
                                          style: AppTextStyles.label(
                                              color: AppColors.tempHighColor),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),

                                const SizedBox(width: 12),

                                // Expand icon
                                Icon(
                                  isExpanded
                                      ? Icons.expand_less
                                      : Icons.expand_more,
                                  color: textSecondary,
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Expanded content
                        if (isExpanded)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(
                                  color: cardBorder.withValues(alpha: 0.3),
                                  width: 0.5,
                                ),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Detailed Forecast',
                                  style: AppTextStyles.bodySmall(
                                          color: textPrimary)
                                      .copyWith(fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 12),

                                // Wind Speed
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Wind Speed',
                                      style: AppTextStyles.label(
                                          color: textSecondary),
                                    ),
                                    Text(
                                      '${(day.windSpeed * 2.237).toStringAsFixed(1)} mph',
                                      style: AppTextStyles.bodySmall(
                                          color: textPrimary),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                // Precipitation
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Precipitation',
                                      style: AppTextStyles.label(
                                          color: textSecondary),
                                    ),
                                    Text(
                                      '${WeatherHelper.getRainProbability(day.weatherCode)}%',
                                      style: AppTextStyles.bodySmall(
                                          color: textPrimary),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                // Humidity
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Humidity',
                                      style: AppTextStyles.label(
                                          color: textSecondary),
                                    ),
                                    Text(
                                      '${day.humidity}%',
                                      style: AppTextStyles.bodySmall(
                                          color: textPrimary),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                // Cloud Cover
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Humidity',
                                      style: AppTextStyles.label(
                                          color: textSecondary),
                                    ),
                                    Text(
                                      '${day.humidity}%',
                                      style: AppTextStyles.bodySmall(
                                          color: textPrimary),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ).animate().fadeIn(duration: 300.ms),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(delay: (index * 30).ms)
                      .slideX(begin: 0.1, end: 0));
            },
          ),
    );
  }
}
