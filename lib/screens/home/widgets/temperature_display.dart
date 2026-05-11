import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants.dart';
import '../../../core/utils.dart';
import '../../../providers/weather_provider.dart';

class TemperatureDisplay extends ConsumerWidget {
  final double temperature;

  const TemperatureDisplay({
    Key? key,
    required this.temperature,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFahrenheit = ref.watch(temperatureUnitProvider) as bool? ?? false;

    return Column(
      children: [
        Text(
          TemperatureUtils.formatTemperature(temperature,
              isFahrenheit: isFahrenheit),
          style: const TextStyle(
            fontSize: 72,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        Consumer(
          builder: (context, ref, _) {
            return Container(
              decoration: BoxDecoration(
                color: CARD_BG_COLOR,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () async {
                      ref.read(temperatureUnitProvider.notifier).state = false;
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color:
                            !isFahrenheit ? PRIMARY_ORANGE : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '°C',
                        style: TextStyle(
                          color: !isFahrenheit ? Colors.black : SECONDARY_TEXT,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () async {
                      ref.read(temperatureUnitProvider.notifier).state = true;
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color:
                            isFahrenheit ? PRIMARY_ORANGE : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '°F',
                        style: TextStyle(
                          color: isFahrenheit ? Colors.black : SECONDARY_TEXT,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
