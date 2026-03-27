import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SharedPreferences sharedPreferences;

  // Constructor - This is what was missing!
  SettingsRepositoryImpl({required this.sharedPreferences});

  static const _themeKey = 'theme_mode';
  static const _langKey = 'language_code';

  @override
  Future<ThemeMode> getThemeMode() async {
    final saved = sharedPreferences.getString(_themeKey);
    return switch (saved) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  @override
  Future<void> setThemeMode(ThemeMode mode) async {
    String? value;
    if (mode == ThemeMode.light) value = 'light';
    if (mode == ThemeMode.dark) value = 'dark';

    if (value != null) {
      await sharedPreferences.setString(_themeKey, value);
    } else {
      await sharedPreferences.remove(_themeKey);
    }
  }

  @override
  Future<String> getLanguageCode() async {
    return sharedPreferences.getString(_langKey) ?? 'en';
  }

  @override
  Future<void> setLanguageCode(String code) async {
    await sharedPreferences.setString(_langKey, code);
  }
}