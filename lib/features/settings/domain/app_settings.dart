import 'package:material_ui/material_ui.dart';

@immutable
class AppSettings {
  const AppSettings({
    this.themeMode = ThemeMode.dark,
    this.languageCode = 'en',
  });

  final ThemeMode themeMode;
  final String languageCode;

  Locale get locale => Locale(languageCode);

  bool get isArabic => languageCode == 'ar';

  AppSettings copyWith({ThemeMode? themeMode, String? languageCode}) =>
      AppSettings(
        themeMode: themeMode ?? this.themeMode,
        languageCode: languageCode ?? this.languageCode,
      );

  @override
  bool operator ==(Object other) =>
      other is AppSettings &&
      other.themeMode == themeMode &&
      other.languageCode == languageCode;

  @override
  int get hashCode => Object.hash(themeMode, languageCode);
}
