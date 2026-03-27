// lib/app/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Tajawal TextTheme - This is the key
final TextTheme tajawalTextTheme = GoogleFonts.tajawalTextTheme();

/// Light Theme with Tajawal applied everywhere
ThemeData lightTheme() {
  final base = ThemeData.light(useMaterial3: true);

  return base.copyWith(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blueGrey,
      brightness: Brightness.light,
    ),
    // Apply Tajawal to ALL text styles
    textTheme: tajawalTextTheme,
    primaryTextTheme: tajawalTextTheme,

    // Force ListTile / RadioListTile to respect the theme
    listTileTheme: ListTileThemeData(
      titleTextStyle: tajawalTextTheme.titleMedium,
      subtitleTextStyle: tajawalTextTheme.bodyMedium,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black87,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: tajawalTextTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    ),

    scaffoldBackgroundColor: Colors.grey.shade50,
  );
}

/// Dark Theme with Tajawal
ThemeData darkTheme() {
  final base = ThemeData.dark(useMaterial3: true);

  return base.copyWith(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blueGrey,
      brightness: Brightness.dark,
    ),
    textTheme: tajawalTextTheme,
    primaryTextTheme: tajawalTextTheme,

    listTileTheme: ListTileThemeData(
      titleTextStyle: tajawalTextTheme.titleMedium?.copyWith(color: Colors.white70),
      subtitleTextStyle: tajawalTextTheme.bodyMedium?.copyWith(color: Colors.white70),
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: const Color(0xFF1E1E1E),
      foregroundColor: Colors.white70,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: tajawalTextTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: Colors.white70,
      ),
    ),

    scaffoldBackgroundColor: const Color(0xFF121212),
  );
}