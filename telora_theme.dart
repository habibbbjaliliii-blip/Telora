import 'package:flutter/material.dart';

class TeloraTheme {
  static const navy = Color(0xFF101D38);
  static const navyLight = Color(0xFF1D2D4B);
  static const gold = Color(0xFFE5C36A);
  static const cream = Color(0xFFF7F4EC);

  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: navy,
    colorScheme: const ColorScheme.dark(
      primary: gold,
      secondary: gold,
      surface: navyLight,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: navy,
      foregroundColor: cream,
      elevation: 0,
    ),
    cardTheme: CardTheme(
      color: navyLight,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: navyLight,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: gold),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: gold,
        foregroundColor: navy,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
  );
}
