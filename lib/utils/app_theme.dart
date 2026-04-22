import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    primaryColor: const Color(0xFF0D0D0D),
    colorScheme: ColorScheme.fromSwatch(
      primarySwatch: Colors.grey,
      accentColor: const Color(0xFFC6A86E),
      backgroundColor: const Color(0xFFFFFFFF),
    ),
    cardColor: const Color(0xFFF7F7F7),
    textTheme: TextTheme(
      displayLarge: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Color(0xFF0D0D0D),
      ),
      displayMedium: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Color(0xFF0D0D0D),
      ),
      bodyLarge: const TextStyle(
        fontSize: 16,
        color: Color(0xFF0D0D0D),
      ),
      bodySmall: const TextStyle(
        fontSize: 13,
        color: Color(0xFF666666),
      ),
    ),
  );
}