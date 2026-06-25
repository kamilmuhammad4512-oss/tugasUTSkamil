import 'package:flutter/material.dart';

class AppTheme {
  static const Color midnight = Color(0xFF0B1220);
  static const Color surface = Color(0xFF121B2E);
  static const Color neonGreen = Color(0xFF22C55E);
  static const Color electricBlue = Color(0xFF3B82F6);
  static const Color scoreOrange = Color(0xFFF97316);
  static const Color softText = Color(0xFF9CA3AF);

  static ThemeData get darkTheme {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: midnight,
      colorScheme: const ColorScheme.dark(
        primary: neonGreen,
        secondary: electricBlue,
        surface: surface,
        tertiary: scoreOrange,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: midnight,
        elevation: 0,
        centerTitle: false,
      ),
      textTheme: base.textTheme.apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
    );
  }

  static ThemeData get lightTheme {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: const Color(0xFFF3F7FB),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF0E9F6E),
        secondary: Color(0xFF2563EB),
        surface: Colors.white,
        tertiary: Color(0xFFF97316),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFF3F7FB),
        elevation: 0,
        centerTitle: false,
        foregroundColor: Colors.black,
      ),
    );
  }
}
