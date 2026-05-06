import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_event.dart';

class UnitToggle extends StatelessWidget {
  final bool isCelsius;

  const UnitToggle({required this.isCelsius, super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? AppColors.darkBgCard : AppColors.lightBgCard;
    final accentColor = isDark ? AppColors.darkAccent : AppColors.lightAccent;

    return GestureDetector(
      onTap: () {
        context.read<WeatherBloc>().add(const ToggleTemperatureUnit());
      },
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: bgColor,
          border: Border.all(
            color: isDark
                ? AppColors.darkCardBorder
                : AppColors.lightCardBorder,
            width: 0.5,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: isCelsius ? 0 : 1),
              duration: const Duration(milliseconds: 300),
              builder: (context, value, child) {
                return Stack(
                  children: [
                    Container(
                      width: 44,
                      height: 32,
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: value),
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(value * 44, 0),
                      child: Container(
                        width: 44,
                        height: 32,
                        decoration: BoxDecoration(
                          color: accentColor.withValues(alpha: 1 - value),
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      AppStrings.celsius,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.label(
                        color: isCelsius ? Colors.white : accentColor,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      AppStrings.fahrenheit,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.label(
                        color: !isCelsius ? Colors.white : accentColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
