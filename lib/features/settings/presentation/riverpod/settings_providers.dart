// lib/features/settings/presentation/riverpod/settings_providers.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../../../injection_container.dart' as di;

part 'settings_providers.g.dart';

@riverpod
class LanguageNotifier extends _$LanguageNotifier {
  @override
  Future<String> build() async {
    final repo = di.sl<SettingsRepository>();
    return await repo.getLanguageCode();
  }

  Future<void> changeLanguage(String code) async {
    final repo = di.sl<SettingsRepository>();
    await repo.setLanguageCode(code);

    // Important: do NOT use ref.context here (async gap + lint warning)
    // Instead → caller widget will handle locale change via EasyLocalization.of(context)
    state = AsyncData(code);
  }
}