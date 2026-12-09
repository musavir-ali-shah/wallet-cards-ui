import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';

/// Plus Jakarta Sans for headings and amounts, Inter for body text,
/// IBM Plex Sans Arabic for everything when the locale is Arabic.
abstract final class AppTypography {
  static TextTheme textTheme(WalletColors colors, {required bool arabic}) {
    TextStyle display(double size, FontWeight weight) {
      final base = TextStyle(
        fontSize: size,
        fontWeight: weight,
        color: colors.textPrimary,
        letterSpacing: arabic ? 0 : -0.2,
      );
      return arabic
          ? GoogleFonts.ibmPlexSansArabic(textStyle: base)
          : GoogleFonts.plusJakartaSans(textStyle: base);
    }

    TextStyle body(double size, FontWeight weight, Color color) {
      final base = TextStyle(fontSize: size, fontWeight: weight, color: color);
      return arabic
          ? GoogleFonts.ibmPlexSansArabic(textStyle: base)
          : GoogleFonts.inter(textStyle: base);
    }

    return TextTheme(
      displaySmall: display(40, FontWeight.w600).copyWith(height: 1.1),
      headlineSmall: display(28, FontWeight.w600),
      titleLarge: display(22, FontWeight.w600),
      titleMedium: display(17, FontWeight.w600),
      titleSmall: display(15, FontWeight.w600),
      bodyLarge: body(15, FontWeight.w400, colors.textPrimary),
      bodyMedium: body(14, FontWeight.w400, colors.textPrimary),
      bodySmall: body(12, FontWeight.w400, colors.textSecondary),
      labelLarge: display(15, FontWeight.w600),
      labelMedium: body(13, FontWeight.w500, colors.textPrimary),
      labelSmall: body(11, FontWeight.w500, colors.textSecondary),
    );
  }

  /// Amounts use fixed-width digits so numbers don't jitter while animating.
  static TextStyle tabular(TextStyle style) =>
      style.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
}
