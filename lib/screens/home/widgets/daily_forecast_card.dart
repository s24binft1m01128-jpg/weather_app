import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/screens/forecast/full_forecast_screen.dart';
import '../../../core/constants.dart';
import '../../../core/utils.dart';
import '../../../data/models/weather_model.dart';
import '../../../providers/weather_provider.dart';
import 'condition_icon.dart';

class DailyForecastCard extends ConsumerWidget {
  final List<ForecastDay> forecastDays;

  const DailyForecastCard({
    Key? key,
    required this.forecastDays,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFahrenheit = ref.watch(temperatureUnitProvider) as bool? ?? false;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(CARD_PADDING),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Daily Forecast',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const FullForecastScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    '15 Days >',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: PRIMARY_ORANGE,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: forecastDays.length.clamp(0, 6),
              separatorBuilder: (_, __) =>
                  const Divider(color: Colors.transparent, height: 8),
              itemBuilder: (context, index) {
                final day = forecastDays[index];
                return _DailyForecastRow(
                  day: day,
                  isFahrenheit: isFahrenheit,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DailyForecastRow extends StatelessWidget {
  final ForecastDay day;
  final bool isFahrenheit;

  const _DailyForecastRow({
    required this.day,
    required this.isFahrenheit,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Day detail view coming soon'),
            duration: Duration(seconds: 2),
          ),
        );
      },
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
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Text(
                  day.shortDate,
                  style: const TextStyle(
                    fontSize: 12,
                    color: SECONDARY_TEXT,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ConditionIcon(
              conditionCode: day.conditionCode,
              size: 24,
            ),
          ),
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
          Expanded(
            child: Text(
              TemperatureUtils.formatTemperature(
                day.tempMin,
                isFahrenheit: isFahrenheit,
              ),
              style: const TextStyle(
                fontSize: 13,
                color: TEMP_LOW_BLUE,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.end,
            ),
          ),
          Expanded(
            child: Text(
              TemperatureUtils.formatTemperature(
                day.tempMax,
                isFahrenheit: isFahrenheit,
              ),
              style: const TextStyle(
                fontSize: 13,
                color: TEMP_HIGH_ORANGE,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.end,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.chevron_right,
            color: SECONDARY_TEXT,
            size: 20,
          ),
        ],
      ),
    );
  }
}
