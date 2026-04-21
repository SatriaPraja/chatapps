import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:chatapps/app/theme/dark-mode.dart';
import 'package:chatapps/app/theme/light-mode.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'theme';

  ThemeData _themeData = lightMode;

  ThemeData get themeData => _themeData;

  bool get isDarkMode => _themeData == darkMode;

  ThemeProvider() {
    _loadTheme();
  }

  set themeData(ThemeData themeData) {
    _themeData = themeData;
    _saveTheme();
    notifyListeners();
  }

  void toggleTheme() {
    if (_themeData == lightMode) {
      themeData = darkMode;
    } else {
      themeData = lightMode;
    }
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkMode = prefs.getBool(_themeKey) ?? false;
    _themeData = isDarkMode ? darkMode : lightMode;
    notifyListeners();
    print('Loaded theme: ${isDarkMode ? 'Dark Mode' : 'Light Mode'}'); // Debug print
  }

  Future<void> _saveTheme() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDarkMode);
    print('Saved theme: ${isDarkMode ? 'Dark Mode' : 'Light Mode'}'); // Debug print
  }
}
