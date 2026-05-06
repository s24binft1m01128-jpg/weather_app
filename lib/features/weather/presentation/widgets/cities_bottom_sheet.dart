import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_event.dart';

class CitiesBottomSheet extends StatelessWidget {
  final List<String> cities; // Example: ['New York', 'Los Angeles', 'London']

  const CitiesBottomSheet({
    required this.cities,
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
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Select City',
                      style: AppTextStyles.headline(color: textPrimary),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: textSecondary),
                      onPressed: () => context.pop(),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Cities List
                if (cities.isNotEmpty)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: cities
                        .map(
                          (city) => GestureDetector(
                            onTap: () {
                              context.read<WeatherBloc>().add(
                                    LoadWeatherByCity(city),
                                  );
                              context.pop();
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: cardBg,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppColors.darkCardBorder
                                      .withValues(alpha: 0.5),
                                  width: 0.5,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    city,
                                    style: AppTextStyles.bodySmall(
                                        color: textPrimary),
                                  ),
                                  Icon(
                                    Icons.arrow_forward_ios,
                                    size: 14,
                                    color: textSecondary,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  )
                else
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(
                            'No saved cities',
                            style:
                                AppTextStyles.bodySmall(color: textSecondary),
                          ),
                          const SizedBox(height: 12),
                          GestureDetector(
                            onTap: () {
                              context.pop();
                              context.go('/search');
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: AppColors.darkAccentWarm
                                    .withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: AppColors.darkAccentWarm,
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                'Add City',
                                style: AppTextStyles.label(
                                    color: AppColors.darkAccentWarm),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
