import 'package:flutter/material.dart';

// API Configuration
const String OPEN_WEATHER_MAP_API_KEY = 'dc899eaeb835e0b5f70cac852b3d32d7';
const String OPEN_WEATHER_BASE_URL = 'https://api.openweathermap.org/data/2.5';
// Google Maps API - Configure with your own API key
// For Android: Add to android/app/src/main/AndroidManifest.xml
// For iOS: Add to ios/Runner/Info.plist
const String GOOGLE_MAPS_API_KEY = '';
const Duration API_TIMEOUT = Duration(seconds: 15);
const int API_RETRY_COUNT = 2;

// Theme Colors
const Color DARK_BG_COLOR = Color(0xFF0B1937);
const Color DARK_BG_GRADIENT_END = Color(0xFF1A2D5A);
const Color CARD_BG_COLOR = Color(0xFF1E3460);
const Color PRIMARY_ORANGE = Color(0xFFF5A623);
const Color SECONDARY_TEXT = Color(0xFFB0BEC5);
const Color TEMP_LOW_BLUE = Color(0xFF4FC3F7);
const Color TEMP_HIGH_ORANGE = Color(0xFFF5A623);
const Color FOCUS_PURPLE = Color(0xFF7B61FF);
const Color SUCCESS_GREEN = Color(0xFF4CAF50);
const Color ERROR_RED = Color(0xFFEF5350);

// Other Constants
const double CARD_BORDER_RADIUS = 16;
const double CARD_PADDING = 16;
const double SCREEN_PADDING = 16;
const int MIN_ANDROID_API = 21;
const int SEARCH_DEBOUNCE_MS = 400;
const int MAP_PREVIEW_HEIGHT = 220;
