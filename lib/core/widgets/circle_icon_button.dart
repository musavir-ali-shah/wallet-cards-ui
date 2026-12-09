import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';

/// Outlined round icon button, the main button shape in the references.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.diameter = 44,
    this.showBadge = false,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final double diameter;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: colors.surface,
        shape: CircleBorder(side: BorderSide(color: colors.stroke)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: SizedBox.square(
            dimension: diameter,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(icon, size: diameter * 0.45, color: colors.textPrimary),
                if (showBadge)
                  PositionedDirectional(
                    top: diameter * 0.24,
                    end: diameter * 0.26,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: colors.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
