import 'package:flutter/material.dart';

class AppTheme {
  // =========================
  // Light Theme
  // =========================

  static ThemeData lightTheme = ThemeData(
    // Enable Material 3
    useMaterial3: true,

    // Light background
    brightness: Brightness.light,

    // Main color scheme
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
    ),

    // App Background Color
    scaffoldBackgroundColor: const Color(0xffF5F9FF),

    // AppBar Theme
    appBarTheme: const AppBarTheme(
      centerTitle: true,

      elevation: 0,

      backgroundColor: Colors.transparent,

      foregroundColor: Colors.black,

      titleTextStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    ),

    // Card Theme
    cardTheme: CardThemeData(
      elevation: 5,

      shadowColor: Colors.black26,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

      margin: const EdgeInsets.all(10),
    ),

    // Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),

        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),

    // Text Theme
    textTheme: const TextTheme(
      headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),

      headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),

      bodyLarge: TextStyle(fontSize: 16),
    ),
  );

  // =========================
  // Dark Theme
  // =========================

  static ThemeData darkTheme = ThemeData(
    // Enable Material 3
    useMaterial3: true,

    brightness: Brightness.dark,

    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,

      brightness: Brightness.dark,
    ),

    // Dark background
    scaffoldBackgroundColor: const Color(0xff101820),

    // AppBar Theme
    appBarTheme: const AppBarTheme(
      centerTitle: true,

      elevation: 0,

      backgroundColor: Colors.transparent,

      foregroundColor: Colors.white,

      titleTextStyle: TextStyle(
        fontSize: 22,

        fontWeight: FontWeight.bold,

        color: Colors.white,
      ),
    ),

    // Card Theme
    cardTheme: CardThemeData(
      elevation: 5,

      color: const Color(0xff1E293B),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

      margin: const EdgeInsets.all(10),
    ),

    // Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),

        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    ),

    // Text Theme
    textTheme: const TextTheme(
      headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),

      headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),

      bodyLarge: TextStyle(fontSize: 16),
    ),
  );
}
