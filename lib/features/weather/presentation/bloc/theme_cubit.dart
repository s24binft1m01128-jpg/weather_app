import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit({required Box<dynamic> settingsBox})
    : _settingsBox = settingsBox,
      super(_loadThemeFromBox(settingsBox));

  final Box<dynamic> _settingsBox;

  static const String _themeKey = 'theme_mode';

  static ThemeMode _loadThemeFromBox(Box<dynamic> box) {
    final savedTheme = box.get(_themeKey, defaultValue: 'dark') as String;
    return savedTheme == 'light' ? ThemeMode.light : ThemeMode.dark;
  }

  void toggleTheme() {
    final isCurrentlyDark = state == ThemeMode.dark;
    final newTheme = isCurrentlyDark ? ThemeMode.light : ThemeMode.dark;
    _saveThemeToBox(newTheme);
    emit(newTheme);
  }

  void setTheme(ThemeMode theme) {
    _saveThemeToBox(theme);
    emit(theme);
  }

  Future<void> _saveThemeToBox(ThemeMode theme) async {
    final themeString = theme == ThemeMode.light ? 'light' : 'dark';
    await _settingsBox.put(_themeKey, themeString);
  }
}
