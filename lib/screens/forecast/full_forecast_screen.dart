import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../core/constants.dart';
import '../../core/theme.dart';
import '../../core/utils.dart';
import '../../data/models/weather_model.dart';
import '../../providers/weather_provider.dart';
import '../home/widgets/condition_icon.dart';

class FullForecastScreen extends ConsumerWidget {
  const FullForecastScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFahrenheit = ref.watch(temperatureUnitProvider) as bool? ?? false;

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
                        '15-Day Forecast',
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
              // Forecast List
              Expanded(
                child: ref.watch(weatherProvider('London')).when(
                      data: (weather) => _buildForecastList(
                        weather.forecastDays,
                        isFahrenheit,
                      ),
                      loading: () => const Center(
                        child: CircularProgressIndicator(color: PRIMARY_ORANGE),
                      ),
                      error: (error, _) => Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.error_outline,
                              size: 48,
                              color: ERROR_RED,
                            ),
                            const SizedBox(height: 16),
                            Text(error.toString()),
                          ],
                        ),
                      ),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForecastList(List<ForecastDay> days, bool isFahrenheit) {
    return RefreshIndicator(
      onRefresh: () async {
        // Refresh logic here
      },
      color: PRIMARY_ORANGE,
      child: ListView.builder(
        padding: const EdgeInsets.all(SCREEN_PADDING),
        itemCount: days.length,
        itemBuilder: (context, index) {
          final day = days[index];
          return _ForecastCard(day: day, isFahrenheit: isFahrenheit);
        },
      ),
    );
  }
}

class _ForecastCard extends StatelessWidget {
  final ForecastDay day;
  final bool isFahrenheit;

  const _ForecastCard({
    required this.day,
    required this.isFahrenheit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(CARD_PADDING),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    day.dayName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    DateFormat('MMM dd, yyyy').format(day.dateTime),
                    style: const TextStyle(
                      fontSize: 12,
                      color: SECONDARY_TEXT,
                    ),
                  ),
                ],
              ),
            ),
            ConditionIcon(conditionCode: day.conditionCode, size: 32),
            Expanded(
              flex: 2,
              child: Text(
                day.condition,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            Column(
              children: [
                Text(
                  TemperatureUtils.formatTemperature(
                    day.tempMin,
                    isFahrenheit: isFahrenheit,
                  ),
                  style: const TextStyle(
                    fontSize: 14,
                    color: TEMP_LOW_BLUE,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Icon(Icons.arrow_downward,
                    size: 12, color: TEMP_LOW_BLUE),
              ],
            ),
            Column(
              children: [
                Text(
                  TemperatureUtils.formatTemperature(
                    day.tempMax,
                    isFahrenheit: isFahrenheit,
                  ),
                  style: const TextStyle(
                    fontSize: 14,
                    color: TEMP_HIGH_ORANGE,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Icon(Icons.arrow_upward,
                    size: 12, color: TEMP_HIGH_ORANGE),
              ],
            ),
            const Icon(Icons.chevron_right, color: SECONDARY_TEXT),
          ],
        ),
      ),
    );
  }
}
