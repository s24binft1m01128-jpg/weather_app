import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants.dart';
import '../../core/theme.dart';
import '../../providers/weather_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late bool _showFeelsLike;
  late bool _show24HourFormat;

  @override
  void initState() {
    super.initState();
    _loadDisplaySettings();
  }

  Future<void> _loadDisplaySettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _showFeelsLike = prefs.getBool('show_feels_like') ?? true;
      _show24HourFormat = prefs.getBool('show_24h_format') ?? false;
    });
  }

  Future<void> _saveDisplaySettings() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('show_feels_like', _showFeelsLike);
    prefs.setBool('show_24h_format', _show24HourFormat);
  }

  Future<void> _clearRecentSearches() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove('recent_searches');
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Recent searches cleared')),
      );
    }
  }

  Future<void> _clearAppCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('App cache cleared')),
      );
    }
  }

  void _showConfirmDialog(
      String title, String message, VoidCallback onConfirm) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: CARD_BG_COLOR,
        title: Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          message,
          style: const TextStyle(color: SECONDARY_TEXT),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child:
                const Text('Cancel', style: TextStyle(color: SECONDARY_TEXT)),
          ),
          FilledButton(
            onPressed: () {
              context.pop();
              onConfirm();
            },
            style: FilledButton.styleFrom(backgroundColor: PRIMARY_ORANGE),
            child: const Text('Confirm', style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isFahrenheit = ref.watch(temperatureUnitProvider);
    final isMph = ref.watch(speedUnitProvider);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.bgGradient),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(SCREEN_PADDING),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go('/');
                        }
                      },
                      child: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        'Settings',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Settings
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(SCREEN_PADDING),
                  children: [
                    // UNITS Section
                    _buildSectionTitle('UNITS'),
                    const SizedBox(height: 12),
                    _buildToggleOption(
                      label: 'Temperature: Celsius (°C)',
                      value: false,
                      isSelected: !isFahrenheit,
                      onChanged: () {
                        ref.read(temperatureUnitProvider.notifier).state =
                            false;
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildToggleOption(
                      label: 'Temperature: Fahrenheit (°F)',
                      value: true,
                      isSelected: isFahrenheit,
                      onChanged: () {
                        ref.read(temperatureUnitProvider.notifier).state = true;
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildToggleOption(
                      label: 'Wind Speed: km/h',
                      value: false,
                      isSelected: !isMph,
                      onChanged: () {
                        ref.read(speedUnitProvider.notifier).state = false;
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildToggleOption(
                      label: 'Wind Speed: mph',
                      value: true,
                      isSelected: isMph,
                      onChanged: () {
                        ref.read(speedUnitProvider.notifier).state = true;
                      },
                    ),
                    const SizedBox(height: 32),

                    // DISPLAY Section
                    _buildSectionTitle('DISPLAY'),
                    const SizedBox(height: 12),
                    _buildInfoTile(
                      icon: Icons.dark_mode,
                      label: 'Dark Theme',
                      description: 'Currently enabled',
                    ),
                    const SizedBox(height: 12),
                    _buildSwitchOption(
                      label: 'Show "Feels Like"',
                      value: _showFeelsLike,
                      onChanged: (value) {
                        setState(() => _showFeelsLike = value);
                        _saveDisplaySettings();
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildSwitchOption(
                      label: '24-Hour Time Format',
                      value: _show24HourFormat,
                      onChanged: (value) {
                        setState(() => _show24HourFormat = value);
                        _saveDisplaySettings();
                      },
                    ),
                    const SizedBox(height: 32),

                    // NOTIFICATIONS Section
                    _buildSectionTitle('NOTIFICATIONS'),
                    const SizedBox(height: 12),
                    _buildButtonOption(
                      label: 'Daily Weather Summary',
                      description: 'Coming soon',
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Feature coming soon'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildButtonOption(
                      label: 'Severe Weather Alerts',
                      description: 'Coming soon',
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Feature coming soon'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildButtonOption(
                      label: 'Rain Alerts',
                      description: 'Coming soon',
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Feature coming soon'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 32),

                    // DATA Section
                    _buildSectionTitle('DATA'),
                    const SizedBox(height: 12),
                    _buildButtonOption(
                      label: 'Clear Recent Searches',
                      description: 'Remove search history',
                      onPressed: () {
                        _showConfirmDialog(
                          'Clear Recent Searches',
                          'Are you sure? This action cannot be undone.',
                          _clearRecentSearches,
                        );
                      },
                      isDanger: true,
                    ),
                    const SizedBox(height: 12),
                    _buildButtonOption(
                      label: 'Clear App Cache',
                      description: 'Remove all cached data',
                      onPressed: () {
                        _showConfirmDialog(
                          'Clear App Cache',
                          'Are you sure? This will reset all settings.',
                          _clearAppCache,
                        );
                      },
                      isDanger: true,
                    ),
                    const SizedBox(height: 32),

                    // ABOUT Section
                    _buildSectionTitle('ABOUT'),
                    const SizedBox(height: 12),
                    _buildInfoTile(
                      icon: Icons.info,
                      label: 'Version',
                      description: 'v1.0.0',
                    ),
                    const SizedBox(height: 12),
                    _buildInfoTile(
                      icon: Icons.language,
                      label: 'Weather Data',
                      description: 'OpenWeatherMap',
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: PRIMARY_ORANGE,
        letterSpacing: 1,
      ),
    );
  }

  Widget _buildToggleOption({
    required String label,
    required bool value,
    required bool isSelected,
    required VoidCallback onChanged,
  }) {
    return GestureDetector(
      onTap: onChanged,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? PRIMARY_ORANGE : CARD_BG_COLOR,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(CARD_BORDER_RADIUS),
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white,
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                border: Border.all(
                  color: isSelected ? PRIMARY_ORANGE : SECONDARY_TEXT,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              child: isSelected
                  ? const Center(
                      child: Icon(
                        Icons.check,
                        size: 16,
                        color: PRIMARY_ORANGE,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchOption({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: CARD_BG_COLOR),
        borderRadius: BorderRadius.circular(CARD_BORDER_RADIUS),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: PRIMARY_ORANGE,
          ),
        ],
      ),
    );
  }

  Widget _buildButtonOption({
    required String label,
    required String description,
    required VoidCallback onPressed,
    bool isDanger = false,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: isDanger ? Colors.red.shade700 : CARD_BG_COLOR,
          ),
          borderRadius: BorderRadius.circular(CARD_BORDER_RADIUS),
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      color: isDanger ? Colors.red.shade300 : Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 12,
                      color: SECONDARY_TEXT,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: isDanger ? Colors.red.shade300 : PRIMARY_ORANGE,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String label,
    required String description,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: CARD_BG_COLOR),
        borderRadius: BorderRadius.circular(CARD_BORDER_RADIUS),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Icon(icon, color: PRIMARY_ORANGE, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: SECONDARY_TEXT,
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
