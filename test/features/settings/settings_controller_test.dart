import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wallet_cards_ui/features/settings/presentation/settings_controller.dart';

Future<ProviderContainer> makeContainer(Map<String, Object> stored) async {
  SharedPreferences.setMockInitialValues(stored);
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('defaults to dark theme and English', () async {
    final container = await makeContainer({});
    final settings = container.read(settingsControllerProvider);
    expect(settings.themeMode, ThemeMode.dark);
    expect(settings.languageCode, 'en');
  });

  test('saves changes so they survive a restart', () async {
    final container = await makeContainer({});
    final controller = container.read(settingsControllerProvider.notifier);
    await controller.setThemeMode(ThemeMode.light);
    await controller.setLanguage('ar');

    final prefs = await SharedPreferences.getInstance();
    final restarted = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(restarted.dispose);
    final settings = restarted.read(settingsControllerProvider);
    expect(settings.themeMode, ThemeMode.light);
    expect(settings.isArabic, isTrue);
  });

  test('ignores unknown stored values', () async {
    final container = await makeContainer({
      'settings.themeMode': 'neon',
      'settings.languageCode': 'fr',
    });
    final settings = container.read(settingsControllerProvider);
    expect(settings.themeMode, ThemeMode.dark);
    expect(settings.languageCode, 'en');
  });
}
