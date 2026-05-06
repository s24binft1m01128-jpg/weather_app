import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/utils/date_helper.dart';

class CustomTopBar extends StatelessWidget {
  final String cityName;
  final DateTime dateTime;
  final VoidCallback onMenuPressed;
  final VoidCallback onGridPressed;
  final VoidCallback onRefreshPressed;

  const CustomTopBar({
    required this.cityName,
    required this.dateTime,
    required this.onMenuPressed,
    required this.onGridPressed,
    required this.onRefreshPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          // ✅ Hamburger Menu (Left)
          IconButton(
            icon: Icon(Icons.menu, color: textPrimary),
            onPressed: onMenuPressed,
            tooltip: 'Menu',
          ),

          // ✅ City Name + Date/Time (Center)
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    cityName,
                    style: AppTextStyles.headline(color: textPrimary),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    DateHelper.formatDate(dateTime),
                    style: AppTextStyles.label(color: textSecondary),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),

          // ✅ Grid + Refresh Icons (Right)
          IconButton(
            icon: Icon(Icons.apps, color: textPrimary),
            onPressed: onGridPressed,
            tooltip: 'Grid',
          ),
          IconButton(
            icon: Icon(Icons.refresh, color: textPrimary),
            onPressed: onRefreshPressed,
            tooltip: 'Refresh',
          ),
        ],
      ),
    );
  }
}
