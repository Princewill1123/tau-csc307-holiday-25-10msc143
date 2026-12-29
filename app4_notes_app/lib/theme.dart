import 'package:flutter/material.dart';

class Neon {
  static const cyan = Color(0xFF22D3EE);
  static const purple = Color(0xFF8B5CF6);
  static const pink = Color(0xFFEC4899);
  static const orange = Color(0xFFFB923C);

  static const gradient = LinearGradient(
    colors: [cyan, purple, pink, orange],
  );
}

ThemeData buildTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;

  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor:
    dark ? const Color(0xFF07050F) : const Color(0xFFF5F3FF),
    colorScheme: ColorScheme.fromSeed(
      seedColor: Neon.purple,
      brightness: brightness,
    ).copyWith(
      primary: dark ? Neon.cyan : const Color(0xFF6D28D9),
      surface: dark ? const Color(0xFF121022) : Colors.white,
    ),
  );
}