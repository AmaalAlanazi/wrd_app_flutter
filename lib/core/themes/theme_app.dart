import 'package:flutter/material.dart';

class AppTheme {
  /// Dark Gradient
  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF0C0B2A),
      Color(0xFF1A1B4B),
      Color(0xFF3A2D7D),
      Color(0xFF6A57C7),
    ],
  );

  /// Light Gradient
  static const LinearGradient lightGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color.fromARGB(255, 170, 110, 255),
      Color.fromARGB(255, 202, 144, 249),
      Color.fromARGB(255, 210, 187, 251),
      Color.fromARGB(255, 240, 227, 253),
    ],
  );

  /// Dark Theme
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color.fromARGB(0, 234, 221, 221),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromARGB(0, 146, 143, 143),
      elevation: 0,
    ),

    cardTheme: CardThemeData(
      elevation: 10,

      color: Colors.white.withAlpha((0.08 * 255).toInt()),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
  );

  /// Light Theme
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color.fromARGB(0, 226, 214, 214),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color.fromARGB(0, 213, 203, 203),
      elevation: 0,
    ),

    cardTheme: CardThemeData(
      elevation: 8,

      color: Colors.white.withAlpha((0.9 * 255).toInt()),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
  );
}
