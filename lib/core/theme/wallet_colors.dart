import 'package:material_ui/material_ui.dart';

/// Design tokens from docs/DESIGN.md, exposed through the theme so every
/// widget reads colours from one place and light/dark switch for free.
@immutable
class WalletColors extends ThemeExtension<WalletColors> {
  const WalletColors({
    required this.background,
    required this.surface,
    required this.surfaceRaised,
    required this.stroke,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.accent,
    required this.onAccent,
    required this.accentText,
    required this.positive,
    required this.negative,
  });

  static const dark = WalletColors(
    background: Color(0xFF0A0A0A),
    surface: Color(0xFF141414),
    surfaceRaised: Color(0xFF1C1C1C),
    stroke: Color(0xFF262626),
    textPrimary: Color(0xFFF5F5F2),
    textSecondary: Color(0xFF8C8C88),
    textTertiary: Color(0xFF5A5A57),
    accent: Color(0xFFC8F135),
    onAccent: Color(0xFF0A0A0A),
    accentText: Color(0xFFC8F135),
    positive: Color(0xFF8BE38B),
    negative: Color(0xFFFF6B5E),
  );

  static const light = WalletColors(
    background: Color(0xFFF3F4EE),
    surface: Color(0xFFFFFFFF),
    surfaceRaised: Color(0xFFECEEE5),
    stroke: Color(0xFFDCDFD3),
    textPrimary: Color(0xFF0E0E0C),
    textSecondary: Color(0xFF5F625A),
    textTertiary: Color(0xFF9A9D93),
    accent: Color(0xFFC8F135),
    onAccent: Color(0xFF0A0A0A),
    accentText: Color(0xFF5B7300),
    positive: Color(0xFF2E8B3D),
    negative: Color(0xFFD64235),
  );

  final Color background;
  final Color surface;
  final Color surfaceRaised;
  final Color stroke;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color accent;
  final Color onAccent;

  /// Lime used as text. Same as [accent] in dark mode, darker in light mode
  /// so it stays readable on white.
  final Color accentText;
  final Color positive;
  final Color negative;

  @override
  WalletColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceRaised,
    Color? stroke,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? accent,
    Color? onAccent,
    Color? accentText,
    Color? positive,
    Color? negative,
  }) {
    return WalletColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceRaised: surfaceRaised ?? this.surfaceRaised,
      stroke: stroke ?? this.stroke,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      accentText: accentText ?? this.accentText,
      positive: positive ?? this.positive,
      negative: negative ?? this.negative,
    );
  }

  @override
  WalletColors lerp(WalletColors? other, double t) {
    if (other == null) return this;
    return WalletColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceRaised: Color.lerp(surfaceRaised, other.surfaceRaised, t)!,
      stroke: Color.lerp(stroke, other.stroke, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      accentText: Color.lerp(accentText, other.accentText, t)!,
      positive: Color.lerp(positive, other.positive, t)!,
      negative: Color.lerp(negative, other.negative, t)!,
    );
  }
}

extension WalletThemeContext on BuildContext {
  WalletColors get colors => Theme.of(this).extension<WalletColors>()!;
  TextTheme get textStyles => Theme.of(this).textTheme;
}
