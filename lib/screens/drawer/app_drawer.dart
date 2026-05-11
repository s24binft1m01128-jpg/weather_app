import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants.dart';
import '../../core/theme.dart';

class AppDrawer extends StatelessWidget {
  final String appVersion = '1.0.0';

  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(gradient: AppTheme.bgGradient),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Header
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    PRIMARY_ORANGE.withOpacity(0.8),
                    PRIMARY_ORANGE.withOpacity(0.6),
                  ],
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.cloud_rounded,
                    size: 48,
                    color: Colors.white,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'WeatherWave',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Your Personal Weather Guide',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            // Menu Items
            _buildDrawerItem(
              context,
              icon: Icons.home,
              title: 'Home',
              onTap: () {
                Navigator.pop(context);
                context.go('/');
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.search,
              title: 'Search City',
              onTap: () {
                Navigator.pop(context);
                context.push('/search');
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.calendar_today,
              title: '15-Day Forecast',
              onTap: () {
                Navigator.pop(context);
                context.push('/forecast');
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.air,
              title: 'Wind & Pressure',
              onTap: () {
                Navigator.pop(context);
                context.push('/wind-pressure');
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.map,
              title: 'Radar Map',
              onTap: () {
                Navigator.pop(context);
                context.push('/radar');
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.settings,
              title: 'Settings',
              onTap: () {
                Navigator.pop(context);
                context.push('/settings');
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.notifications,
              title: 'Notifications',
              onTap: () {
                Navigator.pop(context);
                context.push('/notifications');
              },
            ),
            const Divider(color: SECONDARY_TEXT),
            _buildDrawerItem(
              context,
              icon: Icons.info,
              title: 'About App',
              onTap: () {
                Navigator.pop(context);
                context.push('/about');
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.privacy_tip,
              title: 'Privacy Policy',
              onTap: () {
                Navigator.pop(context);
                _showPrivacyPolicy(context);
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.star,
              title: 'Rate App',
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Opening app store...'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.share,
              title: 'Share App',
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Share app with friends'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
            const Spacer(),
            // Footer
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(color: SECONDARY_TEXT),
                  const SizedBox(height: 8),
                  Text(
                    'Version $appVersion',
                    style: const TextStyle(
                      fontSize: 12,
                      color: SECONDARY_TEXT,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Made with ❤️ using Flutter',
                    style: TextStyle(
                      fontSize: 11,
                      color: SECONDARY_TEXT,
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

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: PRIMARY_ORANGE),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white),
      ),
      onTap: onTap,
      hoverColor: CARD_BG_COLOR.withOpacity(0.5),
    );
  }

  void _showPrivacyPolicy(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: CARD_BG_COLOR,
        title: const Text(
          'Privacy Policy',
          style: TextStyle(color: Colors.white),
        ),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'WeatherWave Privacy Policy',
                style: TextStyle(
                  color: PRIMARY_ORANGE,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'We collect only the weather data from OpenWeatherMap API based on your search. '
                'Your location is never stored permanently. All data is fetched in real-time.\n\n'
                'Recent searches are stored locally on your device for convenience.\n\n'
                'We do not share your data with third parties.',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Close',
              style: TextStyle(color: PRIMARY_ORANGE),
            ),
          ),
        ],
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: CARD_BG_COLOR,
        title: const Text(
          'About WeatherWave',
          style: TextStyle(color: Colors.white),
        ),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'WeatherWave v1.0.0',
                style: TextStyle(
                  color: PRIMARY_ORANGE,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              SizedBox(height: 12),
              Text(
                'A beautiful, production-ready weather application built with Flutter.\n\n'
                '✨ Features:\n'
                '• Real-time weather updates\n'
                '• 15-day forecast\n'
                '• Wind & pressure details\n'
                '• Interactive maps\n'
                '• Temperature unit toggle\n'
                '• Recent search history\n\n'
                'Powered by OpenWeatherMap API',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Close',
              style: TextStyle(color: PRIMARY_ORANGE),
            ),
          ),
        ],
      ),
    );
  }
}
