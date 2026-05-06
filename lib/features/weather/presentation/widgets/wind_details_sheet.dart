import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/weather_helper.dart';
import '../../domain/entities/current_weather.dart';

class WindDetailsSheet extends StatefulWidget {
  final CurrentWeather weather;
  final bool isCelsius;

  const WindDetailsSheet({
    required this.weather,
    required this.isCelsius,
    super.key,
  });

  @override
  State<WindDetailsSheet> createState() => _WindDetailsSheetState();
}

class _WindDetailsSheetState extends State<WindDetailsSheet> {
  int _windUnit = 0; // 0: m/s, 1: km/h, 2: mph

  String get _windSpeed {
    switch (_windUnit) {
      case 0:
        return widget.weather.windSpeed.toStringAsFixed(1);
      case 1:
        return (widget.weather.windSpeed * 3.6).toStringAsFixed(1);
      case 2:
        return (widget.weather.windSpeed * 2.237).toStringAsFixed(1);
      default:
        return '0';
    }
  }

  String get _windUnit_ {
    const units = ['m/s', 'km/h', 'mph'];
    return units[_windUnit];
  }

  String _getPressureTrend() {
    // Simple trend indicator based on pressure value
    if (widget.weather.pressure < 1000) {
      return 'Falling';
    } else if (widget.weather.pressure > 1020) {
      return 'Rising';
    }
    return 'Steady';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final cardBg = isDark ? AppColors.darkBgCard : AppColors.lightBgCard;

    final windDir = WeatherHelper.getWindDirection(widget.weather.windDeg);
    final beaufortScale =
        WeatherHelper.getBeaufortScale(widget.weather.windSpeed);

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
                // Title
                Text(
                  'Wind & Pressure Details',
                  style: AppTextStyles.headline(color: textPrimary),
                ),

                const SizedBox(height: 20),

                // Wind Direction Compass
                Center(
                  child: Container(
                    width: 160,
                    height: 160,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: cardBg,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.darkCardBorder.withValues(alpha: 0.5),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Wind Direction',
                          style: AppTextStyles.label(color: textSecondary),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          windDir,
                          style: AppTextStyles.displayCity(
                              color: AppColors.darkAccentWarm),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${widget.weather.windDeg.toStringAsFixed(0)}°',
                          style: AppTextStyles.bodySmall(color: textSecondary),
                        ),
                      ],
                    ),
                  ).animate().scaleXY(begin: 0.8, end: 1),
                ),

                const SizedBox(height: 24),

                // Wind Speed with Unit Toggle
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Wind Speed',
                        style: AppTextStyles.bodySmall(color: textSecondary),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$_windSpeed $_windUnit_',
                            style:
                                AppTextStyles.displayTemp(color: textPrimary),
                          ),
                          Row(
                            children: [
                              for (int i = 0; i < 3; i++)
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _windUnit = i;
                                    });
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(left: 8),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: _windUnit == i
                                          ? AppColors.darkAccentWarm
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: _windUnit == i
                                            ? AppColors.darkAccentWarm
                                            : textSecondary.withValues(
                                                alpha: 0.3),
                                        width: 1,
                                      ),
                                    ),
                                    child: Text(
                                      const ['m/s', 'km/h', 'mph'][i],
                                      style: AppTextStyles.label(
                                        color: _windUnit == i
                                            ? Colors.black
                                            : textSecondary,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Beaufort Scale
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
                        'Beaufort Scale',
                        style: AppTextStyles.bodySmall(color: textSecondary),
                      ),
                      Text(
                        beaufortScale,
                        style: AppTextStyles.headline(color: textPrimary),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // Pressure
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Barometric Pressure',
                        style: AppTextStyles.bodySmall(color: textSecondary),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${widget.weather.pressure} mbar',
                                style:
                                    AppTextStyles.headline(color: textPrimary),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _getPressureTrend(),
                                style: AppTextStyles.label(
                                    color: AppColors.darkAccentWarm),
                              ),
                            ],
                          ),
                          Text(
                            _getPressureTrend() == 'Rising'
                                ? '📈'
                                : _getPressureTrend() == 'Falling'
                                    ? '📉'
                                    : '➡️',
                            style: const TextStyle(fontSize: 32),
                          ),
                        ],
                      ),
                    ],
                  ),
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
