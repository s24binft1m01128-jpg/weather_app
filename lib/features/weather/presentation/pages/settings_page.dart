import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../bloc/theme_cubit.dart';
import '../bloc/weather_bloc.dart';
import '../bloc/weather_state.dart';
import '../widgets/unit_toggle.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  void initState() {
    super.initState();
    // Settings are managed by BLoCs
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settingsTitle)),
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          final isCelsius = (state is WeatherLoaded) ? state.isCelsius : true;

          return ListView(
            children: [
              ListTile(
                title: Text(
                  AppStrings.temperature,
                  style: AppTextStyles.headline(
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.lightTextPrimary,
                  ),
                ),
                subtitle: Text(
                  isCelsius ? AppStrings.celsius : AppStrings.fahrenheit,
                  style: AppTextStyles.bodySmall(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
                trailing: UnitToggle(isCelsius: isCelsius),
              ),
              const Divider(),
              BlocBuilder<ThemeCubit, ThemeMode>(
                builder: (context, themeMode) {
                  return ListTile(
                    title: Text(
                      AppStrings.theme,
                      style: AppTextStyles.headline(
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.lightTextPrimary,
                      ),
                    ),
                    subtitle: Text(
                      themeMode == ThemeMode.dark
                          ? AppStrings.darkTheme
                          : AppStrings.lightTheme,
                      style: AppTextStyles.bodySmall(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                    trailing: Switch(
                      value: themeMode == ThemeMode.dark,
                      onChanged: (value) {
                        context.read<ThemeCubit>().setTheme(
                          value ? ThemeMode.dark : ThemeMode.light,
                        );
                      },
                    ),
                  );
                },
              ),
              const Divider(),
              ListTile(
                title: Text(
                  AppStrings.clearCache,
                  style: AppTextStyles.headline(
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.lightTextPrimary,
                  ),
                ),
                trailing: const Icon(Icons.delete_outline),
                onTap: () async {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text(AppStrings.clearCache),
                      content: const Text('Are you sure?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(AppStrings.cancel),
                        ),
                        TextButton(
                          onPressed: () async {
                            final box = Hive.box('weather_cache');
                            await box.clear();
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(AppStrings.cacheCleared),
                                ),
                              );
                              Navigator.pop(context);
                            }
                          },
                          child: const Text(AppStrings.ok),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const Divider(),
              ListTile(
                title: Text(
                  AppStrings.about,
                  style: AppTextStyles.headline(
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.lightTextPrimary,
                  ),
                ),
                subtitle: Text(
                  'WeatherWave ${AppStrings.appVersion}',
                  style: AppTextStyles.bodySmall(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
