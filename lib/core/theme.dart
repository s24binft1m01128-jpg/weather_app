import 'package:flutter/material.dart';
import 'constants.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: DARK_BG_COLOR,
      appBarTheme: const AppBarTheme(
        backgroundColor: DARK_BG_COLOR,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      cardTheme: const CardThemeData(
        color: CARD_BG_COLOR,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(CARD_BORDER_RADIUS)),
        ),
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          color: Colors.white,
          fontSize: 72,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: TextStyle(
          color: Colors.white,
          fontSize: 56,
          fontWeight: FontWeight.bold,
        ),
        displaySmall: TextStyle(
          color: Colors.white,
          fontSize: 45,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.w600,
        ),
        headlineSmall: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        titleSmall: TextStyle(
          color: SECONDARY_TEXT,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        bodySmall: TextStyle(
          color: SECONDARY_TEXT,
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
        labelLarge: TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: CARD_BG_COLOR,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(CARD_BORDER_RADIUS),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(CARD_BORDER_RADIUS),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(CARD_BORDER_RADIUS),
          borderSide: const BorderSide(color: FOCUS_PURPLE, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(CARD_BORDER_RADIUS),
          borderSide: const BorderSide(color: ERROR_RED, width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(CARD_BORDER_RADIUS),
          borderSide: const BorderSide(color: ERROR_RED, width: 2),
        ),
        hintStyle: const TextStyle(
          color: SECONDARY_TEXT,
          fontSize: 14,
        ),
        prefixIconColor: PRIMARY_ORANGE,
        suffixIconColor: SECONDARY_TEXT,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: PRIMARY_ORANGE,
        foregroundColor: DARK_BG_COLOR,
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: CARD_BG_COLOR,
        deleteIconColor: SECONDARY_TEXT,
        disabledColor: Colors.grey,
        labelStyle: TextStyle(color: Colors.white),
        secondaryLabelStyle: TextStyle(color: Colors.white),
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: CARD_BG_COLOR,
        contentTextStyle: TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(CARD_BORDER_RADIUS)),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: PRIMARY_ORANGE,
        linearTrackColor: Colors.grey,
      ),
    );
  }

  static LinearGradient get bgGradient => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [DARK_BG_COLOR, DARK_BG_GRADIENT_END],
      );

  static InputDecoration getSearchInputDecoration() {
    return InputDecoration(
      hintText: 'Search city...',
      prefixIcon: const Icon(Icons.location_city_rounded),
      suffixIcon: null,
      filled: true,
      fillColor: CARD_BG_COLOR,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(CARD_BORDER_RADIUS),
        borderSide: const BorderSide(color: Colors.transparent),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(CARD_BORDER_RADIUS),
        borderSide: const BorderSide(color: Colors.transparent),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(CARD_BORDER_RADIUS),
        borderSide: const BorderSide(color: FOCUS_PURPLE, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }
}
