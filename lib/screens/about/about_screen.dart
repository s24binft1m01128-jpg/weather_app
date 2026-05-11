import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/constants.dart';
import '../../core/theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _launchUrl(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.bgGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(16),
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
                          'About',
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
                const SizedBox(height: 24),
                // Logo
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: PRIMARY_ORANGE,
                  ),
                  child: const Icon(
                    Icons.cloud,
                    size: 48,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                // App Name
                const Text(
                  'WeatherWave',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                // Version
                const Text(
                  'v1.0.0',
                  style: TextStyle(
                    fontSize: 14,
                    color: SECONDARY_TEXT,
                  ),
                ),
                const SizedBox(height: 32),
                // Description
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const Text(
                        'Your Personal Weather Guide',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'WeatherWave is a beautiful, production-ready Flutter weather application with real-time updates, detailed forecasts, and interactive maps. Stay informed about weather conditions and plan your day with confidence.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: SECONDARY_TEXT,
                          height: 1.6,
                        ),
                      ),
                      const SizedBox(height: 32),
                      // Features
                      const Text(
                        '✨ Key Features',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: PRIMARY_ORANGE,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildFeatureItem('Real-time weather updates'),
                      _buildFeatureItem('15-day forecast'),
                      _buildFeatureItem('Wind & pressure details'),
                      _buildFeatureItem('Interactive OpenStreetMap'),
                      _buildFeatureItem('Temperature unit toggle'),
                      _buildFeatureItem('Recent search history'),
                      const SizedBox(height: 32),
                      // Buttons
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: FilledButton.icon(
                          icon: const Icon(Icons.open_in_new),
                          onPressed: () =>
                              _launchUrl('https://openweathermap.org'),
                          style: FilledButton.styleFrom(
                            backgroundColor: PRIMARY_ORANGE,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          label: const Text(
                            'OpenWeatherMap',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: FilledButton.icon(
                          icon: const Icon(Icons.privacy_tip),
                          onPressed: () => _launchUrl(
                              'https://openweathermap.org/privacy-policy'),
                          style: FilledButton.styleFrom(
                            backgroundColor: CARD_BG_COLOR,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: const BorderSide(
                                color: PRIMARY_ORANGE,
                                width: 1,
                              ),
                            ),
                          ),
                          label: const Text(
                            'Privacy Policy',
                            style: TextStyle(
                              color: PRIMARY_ORANGE,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: FilledButton.icon(
                          icon: const Icon(Icons.star),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Opening Play Store...'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: CARD_BG_COLOR,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: const BorderSide(
                                color: PRIMARY_ORANGE,
                                width: 1,
                              ),
                            ),
                          ),
                          label: const Text(
                            'Rate This App',
                            style: TextStyle(
                              color: PRIMARY_ORANGE,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: FilledButton.icon(
                          icon: const Icon(Icons.share),
                          onPressed: () {
                            Share.share(
                              'Check out WeatherWave - A beautiful weather app built with Flutter! https://example.com',
                            );
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: CARD_BG_COLOR,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: const BorderSide(
                                color: PRIMARY_ORANGE,
                                width: 1,
                              ),
                            ),
                          ),
                          label: const Text(
                            'Share App',
                            style: TextStyle(
                              color: PRIMARY_ORANGE,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      // Developer Info
                      const Text(
                        'Made with ❤️ using Flutter',
                        style: TextStyle(
                          fontSize: 12,
                          color: SECONDARY_TEXT,
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle,
            color: PRIMARY_ORANGE,
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}
