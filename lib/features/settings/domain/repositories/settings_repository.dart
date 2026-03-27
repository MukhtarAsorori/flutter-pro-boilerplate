// lib/features/settings/domain/repositories/settings_repository.dart
import 'package:flutter/material.dart';

abstract interface class SettingsRepository {
  Future<ThemeMode> getThemeMode();
  Future<void> setThemeMode(ThemeMode mode);
  Future<String> getLanguageCode();
  Future<void> setLanguageCode(String code);
}