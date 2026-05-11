import 'package:flutter/material.dart';
import '../../../core/constants.dart';

class WindCompass extends StatelessWidget {
  final int windDegree;
  final String windDirection;

  const WindCompass({
    Key? key,
    required this.windDegree,
    required this.windDirection,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                border: Border.all(color: PRIMARY_ORANGE, width: 2),
                borderRadius: BorderRadius.circular(60),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Transform.rotate(
                      angle: (windDegree * 3.14159265359) / 180,
                      child: const Icon(
                        Icons.arrow_upward,
                        size: 32,
                        color: PRIMARY_ORANGE,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 8,
              child: const Text('N',
                  style: TextStyle(color: SECONDARY_TEXT, fontSize: 10)),
            ),
            Positioned(
              bottom: 8,
              child: const Text('S',
                  style: TextStyle(color: SECONDARY_TEXT, fontSize: 10)),
            ),
            Positioned(
              left: 8,
              child: const Text('W',
                  style: TextStyle(color: SECONDARY_TEXT, fontSize: 10)),
            ),
            Positioned(
              right: 8,
              child: const Text('E',
                  style: TextStyle(color: SECONDARY_TEXT, fontSize: 10)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          windDirection,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          '$windDegree°',
          style: const TextStyle(
            fontSize: 14,
            color: SECONDARY_TEXT,
          ),
        ),
      ],
    );
  }
}
