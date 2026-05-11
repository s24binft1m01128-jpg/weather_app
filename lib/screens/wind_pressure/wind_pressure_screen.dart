import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants.dart';
import '../../core/theme.dart';
import '../../core/utils.dart';
import '../../data/models/weather_model.dart';
import '../../providers/weather_provider.dart';
import 'widgets/metric_card.dart';

import 'widgets/radar_preview.dart';

class WindPressureScreen extends ConsumerWidget {
  const WindPressureScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isMph = ref.watch(speedUnitProvider) as bool? ?? false;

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
                        'Wind & Pressure',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
              // Content
              Expanded(
                child: ref.watch(weatherProvider('London')).when(
                      data: (weather) => _buildContent(
                        context,
                        weather,
                        isMph,
                      ),
                      loading: () => const Center(
                        child: CircularProgressIndicator(color: PRIMARY_ORANGE),
                      ),
                      error: (error, _) => Center(
                        child: Text(error.toString()),
                      ),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, WeatherModel weather, bool isMph) {
    return ListView(
      padding: const EdgeInsets.all(SCREEN_PADDING),
      children: [
        // Visibility and Humidity
        Row(
          children: [
            Expanded(
              child: MetricCard(
                icon: Icons.visibility,
                value: DistanceUtils.formatDistance(weather.visibility),
                label: 'Visibility',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: MetricCard(
                icon: Icons.water_drop,
                value: '${weather.humidity.toStringAsFixed(0)}%',
                label: 'Humidity',
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // Wind & Pressure Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(CARD_PADDING),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Wind & Pressure',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'More >',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: PRIMARY_ORANGE,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  SpeedUtils.formatSpeed(weather.windSpeed, isMph: isMph),
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  weather.beaufortScale,
                  style: const TextStyle(
                    fontSize: 14,
                    color: SECONDARY_TEXT,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              const Text(
                                'Pressure',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: SECONDARY_TEXT,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${weather.pressure.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const Text(
                                'mbar',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: SECONDARY_TEXT,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              const Text(
                                'Direction',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: SECONDARY_TEXT,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                weather.windDirectionCardinal,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: PRIMARY_ORANGE,
                                ),
                              ),
                              Text(
                                '${weather.windDegree}°',
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: SECONDARY_TEXT,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),

        // Radar
        RadarPreview(
          onTap: () {
            context.push('/radar');
          },
        ),
      ],
    );
  }
}
