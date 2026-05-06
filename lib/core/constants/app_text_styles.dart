import 'package:flutter/material.dart';

class AppTextStyles {
  static TextStyle displayTemp({Color? color}) => TextStyle(
    fontSize: 72,
    fontWeight: FontWeight.w300,
    letterSpacing: -2,
    color: color,
  );

  static TextStyle displayCity({Color? color}) =>
      TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: color);

  static TextStyle headline({Color? color}) =>
      TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: color);

  static TextStyle bodyLarge({Color? color}) =>
      TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: color);

  static TextStyle bodySmall({Color? color}) =>
      TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: color);

  static TextStyle label({Color? color}) => TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.8,
    color: color,
  );
}
