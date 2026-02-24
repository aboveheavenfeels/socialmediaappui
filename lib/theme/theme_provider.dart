import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'theme_mode';
  
  ThemeMode _themeMode = ThemeMode.dark;
  bool _isDarkMode = true;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  ThemeProvider() {
    _loadThemeMode();
  }

  Future<void> _loadThemeMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedTheme = prefs.getString(_themeKey);
      
      if (savedTheme != null) {
        _themeMode = savedTheme == 'light' ? ThemeMode.light : ThemeMode.dark;
        _isDarkMode = _themeMode == ThemeMode.dark;
        notifyListeners();
      } else {
        // Set default theme and notify listeners
        _themeMode = ThemeMode.dark;
        _isDarkMode = true;
        notifyListeners();
      }
    } catch (e) {
      // Keep default dark theme if there's an error
      _themeMode = ThemeMode.dark;
      _isDarkMode = true;
      notifyListeners();
      debugPrint('Error loading theme: $e');
    }
  }

  Future<void> toggleTheme() async {
    try {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
      _isDarkMode = _themeMode == ThemeMode.dark;
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_themeKey, _isDarkMode ? 'dark' : 'light');
      
      notifyListeners();
    } catch (e) {
      debugPrint('Error saving theme: $e');
    }
  }

  Future<void> setTheme(ThemeMode themeMode) async {
    try {
      _themeMode = themeMode;
      _isDarkMode = themeMode == ThemeMode.dark;
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_themeKey, _isDarkMode ? 'dark' : 'light');
      
      notifyListeners();
    } catch (e) {
      debugPrint('Error setting theme: $e');
    }
  }
}
