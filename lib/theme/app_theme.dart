import 'package:flutter/material.dart';

class AppTheme {
  // Light Theme Colors
  static const Color lightPrimary = Color(0xFFE91E63); // Pink
  static const Color lightSecondary = Color(0xFF2196F3); // Blue
  static const Color lightBackground = Color(0xFFF5F5F5); // Light background
  static const Color lightSurface = Color(0xFFFFFFFF); // White surface
  static const Color lightOnPrimary = Color(0xFFFFFFFF); // White text
  static const Color lightOnSecondary = Color(0xFFFFFFFF); // White text
  static const Color lightOnBackground = Color(0xFF000000); // Black text on light background
  static const Color lightOnSurface = Color(0xFF000000); // Black text on white surface

  // Dark Theme Colors
  static const Color darkPrimary = Color(0xFFE91E63); // Pink
  static const Color darkSecondary = Color(0xFF2196F3); // Blue
  static const Color darkBackground = Color(0xFF0F0F12);
  static const Color darkSurface = Color(0xFF1A1A1F);
  static const Color darkOnPrimary = Color(0xFFFFFFFF);
  static const Color darkOnSecondary = Color(0xFFFFFFFF);
  static const Color darkOnBackground = Color(0xFFFFFFFF);
  static const Color darkOnSurface = Color(0xFFFFFFFF);

  // Instagram-specific colors
  static const Color instagramBlue = Color(0xFF405DE6);
  static const Color instagramPurple = Color(0xFF833AB4);
  static const Color instagramPink = Color(0xFFE1306C);
  static const Color instagramOrange = Color(0xFFF77737);
  static const Color instagramYellow = Color(0xFFFCAF45);

  // Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: lightPrimary,
      scaffoldBackgroundColor: lightBackground,
      colorScheme: const ColorScheme.light(
        primary: lightPrimary,
        secondary: lightSecondary,
        surface: lightSurface,
        onPrimary: lightOnPrimary,
        onSecondary: lightOnSecondary,
        onBackground: lightOnBackground,
        onSurface: lightOnSurface,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: lightBackground,
        elevation: 0,
        titleTextStyle: const TextStyle(
          color: lightOnBackground,
          fontWeight: FontWeight.w900,
          letterSpacing: 3,
          fontSize: 22,
        ),
        iconTheme: const IconThemeData(color: lightOnBackground),
      ),
      cardTheme: CardThemeData(
        color: lightSurface,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: lightPrimary,
          foregroundColor: lightOnPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: lightOnBackground,
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: lightOnBackground,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(
          color: lightOnBackground,
        ),
        bodyMedium: TextStyle(
          color: lightOnBackground,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: lightSurface,
        selectedItemColor: lightPrimary,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  // Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: darkPrimary,
      scaffoldBackgroundColor: darkBackground,
      colorScheme: const ColorScheme.dark(
        primary: darkPrimary,
        secondary: darkSecondary,
        surface: darkSurface,
        onPrimary: darkOnPrimary,
        onSecondary: darkOnSecondary,
        onBackground: darkOnBackground,
        onSurface: darkOnSurface,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBackground,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: darkOnBackground,
          fontWeight: FontWeight.w900,
          letterSpacing: 3,
          fontSize: 22,
        ),
        iconTheme: IconThemeData(color: darkOnBackground),
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: darkPrimary,
          foregroundColor: darkOnPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: darkOnBackground,
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: darkOnBackground,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: TextStyle(
          color: darkOnBackground,
        ),
        bodyMedium: TextStyle(
          color: darkOnBackground,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: darkSurface,
        selectedItemColor: darkPrimary,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  // Instagram Gradient
  static LinearGradient get instagramGradient {
    return const LinearGradient(
      colors: [instagramPurple, instagramPink, instagramOrange],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }

  // Glass effect for dark theme
  static BoxDecoration get glassEffect {
    return BoxDecoration(
      color: Colors.white.withOpacity(0.03),
      borderRadius: BorderRadius.circular(32),
      border: Border.all(color: Colors.white.withOpacity(0.1)),
    );
  }

  // Glass effect for light theme
  static BoxDecoration get glassEffectLight {
    return BoxDecoration(
      color: Colors.black.withOpacity(0.03),
      borderRadius: BorderRadius.circular(32),
      border: Border.all(color: Colors.black.withOpacity(0.1)),
    );
  }
}
