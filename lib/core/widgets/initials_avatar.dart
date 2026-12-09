import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';

/// Round avatar with initials on a muted tint chosen from the name, so the
/// same person always gets the same colour.
class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar({required this.name, this.diameter = 44, super.key});

  final String name;
  final double diameter;

  String get _initials {
    final words = name.trim().split(RegExp(r'\s+'));
    final letters = words.take(2).map((w) => w.isEmpty ? '' : w[0]);
    return letters.join().toUpperCase();
  }

  double get _hue {
    final sum = name.codeUnits.fold<int>(0, (total, unit) => total + unit);
    return (sum * 37 % 360).toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tint = HSLColor.fromAHSL(
      1,
      _hue,
      isDark ? 0.22 : 0.35,
      isDark ? 0.22 : 0.86,
    ).toColor();
    return Container(
      width: diameter,
      height: diameter,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tint,
        shape: BoxShape.circle,
        border: Border.all(color: colors.stroke),
      ),
      child: Text(
        _initials,
        style: context.textStyles.labelMedium?.copyWith(
          fontSize: diameter * 0.32,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
