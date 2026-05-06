import 'package:flutter/material.dart';

class AppColors {
  // ✅ Modern Weather App Design Colors
  // Primary dark background: #0D1B4B (deep navy)
  static const Color darkBgPrimary = Color(0xFF0D1B4B);
  static const Color darkBgSecondary = Color(0xFF1B2B5F);
  // Card background: rgba(255,255,255,0.08) semi-transparent
  static const Color darkBgCard = Color(0x14FFFFFF);
  static const Color darkCardBorder = Color(0x1FFFFFFF);

  // Accent colors
  static const Color darkAccent = Color(0xFF4FC3F7); // Light blue for low temps
  static const Color darkAccentWarm =
      Color(0xFFF0A500); // Golden yellow highlight
  static const Color tempHighColor =
      Color(0xFFFF7043); // Orange-red for high temps
  static const Color tempLowColor =
      Color(0xFF4FC3F7); // Light blue for low temps

  // Text colors
  static const Color darkTextPrimary = Color(0xFFFFFFFF); // Pure white
  static const Color darkTextSecondary = Color(0x99FFFFFF); // 60% white opacity

  // Light theme palette
  static const Color lightBgPrimary = Color(0xFFE8F4FD);
  static const Color lightBgSecondary = Color(0xFFD0E8F8);
  static const Color lightBgCard = Color(0xA8FFFFFF);
  static const Color lightCardBorder = Color(0x1F0A3C8C);
  static const Color lightAccent = Color(0xFF1D6FBF);
  static const Color lightAccentWarm = Color(0xFFD97706);
  static const Color lightTextPrimary = Color(0xFF0F2447);
  static const Color lightTextSecondary = Color(0xFF4A7AB5);

  // Weather condition gradients - Updated to match modern design
  static const List<Color> sunnyGradient = [
    Color(0xFF0D1B4B),
    Color(0xFF1B2B5F),
    Color(0xFF0D1B4B),
  ];

  static const List<Color> cloudyGradient = [
    Color(0xFF1A2847),
    Color(0xFF0D1B4B),
    Color(0xFF0D1B4B),
  ];

  static const List<Color> rainyGradient = [
    Color(0xFF152D4A),
    Color(0xFF0D1B4B),
    Color(0xFF0D1B4B),
  ];

  static const List<Color> stormyGradient = [
    Color(0xFF0A0F23),
    Color(0xFF0D1B4B),
    Color(0xFF1B2B5F),
  ];

  static const List<Color> snowyGradient = [
    Color(0xFF1A2847),
    Color(0xFF0D1B4B),
    Color(0xFF152D4A),
  ];

  static const List<Color> nightGradient = [
    Color(0xFF050B1A),
    Color(0xFF0D1B4B),
    Color(0xFF1B2B5F),
  ];

  // Helper methods for theme-aware colors
  static Color getBgPrimary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkBgPrimary
        : lightBgPrimary;
  }

  static Color getBgSecondary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkBgSecondary
        : lightBgSecondary;
  }

  static Color getBgCard(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkBgCard
        : lightBgCard;
  }

  static Color getCardBorder(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkCardBorder
        : lightCardBorder;
  }

  static Color getAccent(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkAccent
        : lightAccent;
  }

  static Color getAccentWarm(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkAccentWarm
        : lightAccentWarm;
  }

  static Color getTextPrimary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkTextPrimary
        : lightTextPrimary;
  }

  static Color getTextSecondary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkTextSecondary
        : lightTextSecondary;
  }
}
