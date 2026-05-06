import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../bloc/theme_cubit.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;
    final textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    return Drawer(
      backgroundColor: AppColors.darkBgPrimary,
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Weather App',
                    style: AppTextStyles.displayCity(color: textPrimary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your personal weather companion',
                    style: AppTextStyles.label(color: textSecondary),
                  ),
                ],
              ),
            ),

            const Divider(
              color: Color(0x1FFFFFFF),
              height: 1,
            ),

            // Menu Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 12),
                children: [
                  // Add City
                  _DrawerItem(
                    icon: Icons.add_location,
                    label: 'Add City',
                    onTap: () {
                      context.pop(); // Close drawer
                      context.go('/search');
                    },
                  ),

                  // Settings
                  _DrawerItem(
                    icon: Icons.settings,
                    label: 'Settings',
                    onTap: () {
                      context.pop(); // Close drawer
                      context.go('/settings');
                    },
                  ),

                  const Divider(
                    height: 1,
                    color: Color(0x1FFFFFFF),
                  ),

                  // Theme Toggle
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              isDark ? Icons.dark_mode : Icons.light_mode,
                              color: textSecondary,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Dark Mode',
                              style:
                                  AppTextStyles.bodySmall(color: textPrimary),
                            ),
                          ],
                        ),
                        BlocBuilder<ThemeCubit, ThemeMode>(
                          builder: (context, themeMode) {
                            final isDarkMode = themeMode == ThemeMode.dark;
                            return Switch(
                              value: isDarkMode,
                              activeColor: AppColors.darkAccentWarm,
                              inactiveThumbColor:
                                  textSecondary.withValues(alpha: 0.5),
                              onChanged: (value) {
                                context.read<ThemeCubit>().toggleTheme();
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Divider(
              color: Color(0x1FFFFFFF),
              height: 1,
            ),

            // Footer
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About',
                    style: AppTextStyles.label(color: textSecondary),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Weather App v1.0.0',
                    style: AppTextStyles.label(color: textSecondary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Built with Flutter & Clean Architecture',
                    style: AppTextStyles.label(
                        color: textSecondary.withValues(alpha: 0.6)),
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

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textPrimary =
        isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary;

    return ListTile(
      leading: Icon(icon, color: AppColors.darkAccentWarm),
      title: Text(label, style: AppTextStyles.bodySmall(color: textPrimary)),
      onTap: onTap,
    );
  }
}
