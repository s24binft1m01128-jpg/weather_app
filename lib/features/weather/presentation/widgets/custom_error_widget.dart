import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/errors/failures.dart';

class CustomErrorWidget extends StatelessWidget {
  final Failure failure;
  final VoidCallback onRetry;

  const CustomErrorWidget({
    required this.failure,
    required this.onRetry,
    super.key,
  });

  String _getErrorTitle() {
    if (failure is NetworkFailure) {
      return AppStrings.noInternetError;
    } else if (failure is ServerFailure) {
      return AppStrings.serverError;
    } else if (failure is NotFoundFailure) {
      return AppStrings.cityNotFound;
    } else if (failure is LocationFailure) {
      return AppStrings.locationError;
    }
    return AppStrings.errorTitle;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/animations/error.json',
            width: 100,
            height: 100,
            repeat: true,
            errorBuilder: (context, error, stackTrace) {
              return const Text('😞', style: TextStyle(fontSize: 80));
            },
          ),
          const SizedBox(height: 24),
          Text(
            _getErrorTitle(),
            style: AppTextStyles.headline(
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            failure.message,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text(AppStrings.tryAgain),
          ),
        ],
      ),
    );
  }
}
