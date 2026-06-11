import 'package:flutter/material.dart';

class AppTheme {
  // Palette marron & blanc
  static const Color brun        = Color(0xFF6D4C41); // marron principal
  static const Color brunFonce   = Color(0xFF4E342E); // marron foncé (AppBar)
  static const Color brunClair   = Color(0xFFD7CCC8); // beige clair (accents)
  static const Color fondCreme   = Color(0xFFFFF8F5); // fond blanc cassé
  static const Color blanc       = Colors.white;

  static final lightTheme = ThemeData(
    colorScheme: ColorScheme.light(
      primary: brun,
      onPrimary: blanc,
      secondary: brunFonce,
      onSecondary: blanc,
      surface: blanc,
      onSurface: const Color(0xFF3E2723),
      surfaceContainerHighest: fondCreme,
    ),
    scaffoldBackgroundColor: fondCreme,
    appBarTheme: const AppBarTheme(
      backgroundColor: brunFonce,
      foregroundColor: blanc,
      elevation: 3,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: blanc,
        fontSize: 18,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
      ),
      iconTheme: IconThemeData(color: blanc),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: brun,
      foregroundColor: blanc,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: brun,
        foregroundColor: blanc,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: brun),
    ),
    cardTheme: CardThemeData(
      color: blanc,
      elevation: 3,
      shadowColor: const Color(0x336D4C41),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: brunClair),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: brunClair),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: brun, width: 2),
      ),
      filled: true,
      fillColor: blanc,
      labelStyle: const TextStyle(color: brun),
    ),
    dividerColor: brunClair,
    iconTheme: const IconThemeData(color: brun),
  );
}