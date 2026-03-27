import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Features
import 'features/settings/domain/repositories/settings_repository.dart';
import 'features/settings/data/repositories/settings_repository_impl.dart';

/// Service Locator (Dependency Injection Container)
final sl = GetIt.instance;

/// Initialize all dependencies
Future<void> init() async {
  // =============================================
  // External Dependencies
  // =============================================
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // =============================================
  // Repositories (Data Layer Implementations)
  // =============================================

  // Settings Feature
  sl.registerLazySingleton<SettingsRepository>(
        () => SettingsRepositoryImpl(
      sharedPreferences: sl<SharedPreferences>(),
    ),
  );

  // =============================================
  // Future Repositories (Add here when you create new features)
  // =============================================
  // Example:
  // sl.registerLazySingleton<ConnectionRepository>(
  //   () => ConnectionRepositoryImpl(...),
  // );
  // sl.registerLazySingleton<TherapyRepository>(
  //   () => TherapyRepositoryImpl(...),
  // );

  if (kDebugMode) {
    print('✅ All dependencies registered successfully!');
  }
}