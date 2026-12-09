import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wallet_cards_ui/features/settings/domain/app_settings.dart';

/// Saves theme and language with shared_preferences so they survive restarts.
class SettingsRepository {
  const SettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  static const _themeKey = 'settings.themeMode';
  static const _languageKey = 'settings.languageCode';
  static const supportedLanguages = {'en', 'ar'};

  AppSettings load() {
    const defaults = AppSettings();
    final themeName = _prefs.getString(_themeKey);
    final language = _prefs.getString(_languageKey);
    return AppSettings(
      themeMode: ThemeMode.values.asNameMap()[themeName] ?? defaults.themeMode,
      languageCode: supportedLanguages.contains(language)
          ? language!
          : defaults.languageCode,
    );
  }

  Future<void> save(AppSettings settings) async {
    await _prefs.setString(_themeKey, settings.themeMode.name);
    await _prefs.setString(_languageKey, settings.languageCode);
  }
}
