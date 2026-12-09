import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/money/money.dart';
import 'package:wallet_cards_ui/core/theme/app_typography.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';

/// Shows an amount with dimmed decimals ("$98,230" bright + ".02" dim).
/// Always laid out left-to-right so "-$230.00" keeps its sign in Arabic.
class AmountText extends StatelessWidget {
  const AmountText(
    this.money, {
    required this.style,
    this.showPlus = false,
    this.color,
    this.fractionColor,
    super.key,
  });

  final Money money;
  final TextStyle style;
  final bool showPlus;
  final Color? color;
  final Color? fractionColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final parts = money.parts(showPlus: showPlus);
    final base = AppTypography.tabular(
      style.copyWith(color: color ?? style.color),
    );
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: parts.leading),
          TextSpan(
            text: parts.fraction,
            style: TextStyle(color: fractionColor ?? colors.textTertiary),
          ),
        ],
      ),
      style: base,
      textDirection: TextDirection.ltr,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      semanticsLabel: money.format(showPlus: showPlus),
    );
  }
}
