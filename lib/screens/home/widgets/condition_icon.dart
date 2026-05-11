import 'package:flutter/material.dart';

class ConditionIcon extends StatelessWidget {
  final int conditionCode;
  final double size;

  const ConditionIcon({
    Key? key,
    required this.conditionCode,
    this.size = 80,
  }) : super(key: key);

  IconData _getWeatherIcon(int code) {
    if (code >= 200 && code < 300) return Icons.cloud_queue; // thunderstorm
    if (code >= 300 && code < 500) return Icons.grain; // drizzle
    if (code >= 500 && code < 600) return Icons.cloud_download; // rain
    if (code >= 600 && code < 700) return Icons.ac_unit; // snow
    if (code >= 700 && code < 800) return Icons.cloud; // mist
    if (code == 800) return Icons.wb_sunny; // clear
    if (code > 800) return Icons.wb_cloudy; // clouds
    return Icons.wb_sunny;
  }

  @override
  Widget build(BuildContext context) {
    return Icon(
      _getWeatherIcon(conditionCode),
      size: size,
      color: const Color(0xFFF5A623),
    );
  }
}
