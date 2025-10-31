import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF1976D2),
        brightness: Brightness.light,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontSize: 57.0, fontWeight: FontWeight.bold),
        displayMedium: TextStyle(fontSize: 45.0, fontWeight: FontWeight.bold),
        displaySmall: TextStyle(fontSize: 36.0, fontWeight: FontWeight.bold),
        headlineLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold),
        headlineMedium: TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
        headlineSmall: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(fontSize: 22.0, fontWeight: FontWeight.w500),
        titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
        titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(fontSize: 16.0, height: 1.5),
        bodyMedium: TextStyle(fontSize: 14.0, height: 1.4),
        bodySmall: TextStyle(fontSize: 12.0, height: 1.3),
        labelLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),
        labelMedium: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w500),
        labelSmall: TextStyle(fontSize: 11.0, fontWeight: FontWeight.w500),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF1976D2),
        brightness: Brightness.dark,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontSize: 57.0, fontWeight: FontWeight.bold),
        displayMedium: TextStyle(fontSize: 45.0, fontWeight: FontWeight.bold),
        displaySmall: TextStyle(fontSize: 36.0, fontWeight: FontWeight.bold),
        headlineLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold),
        headlineMedium: TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
        headlineSmall: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(fontSize: 22.0, fontWeight: FontWeight.w500),
        titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
        titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),
        bodyLarge: TextStyle(fontSize: 16.0, height: 1.5),
        bodyMedium: TextStyle(fontSize: 14.0, height: 1.4),
        bodySmall: TextStyle(fontSize: 12.0, height: 1.3),
        labelLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),
        labelMedium: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w500),
        labelSmall: TextStyle(fontSize: 11.0, fontWeight: FontWeight.w500),
      ),
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
