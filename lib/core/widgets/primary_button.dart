import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';

/// The one lime, full-width action of a screen. While [loading] it keeps
/// its size and shows a small progress ring next to [loadingLabel], so the
/// layout never jumps and a second tap does nothing.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.loadingLabel,
    super.key,
  });

  final String label;

  /// Null disables the button.
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;
  final String? loadingLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final iconData = icon;
    return FilledButton(
      onPressed: loading ? null : onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: colors.accent,
        foregroundColor: colors.onAccent,
        // Loading keeps the lime colour; only a truly disabled button greys.
        disabledBackgroundColor: loading ? colors.accent : colors.surfaceRaised,
        disabledForegroundColor: loading
            ? colors.onAccent
            : colors.textTertiary,
        minimumSize: const Size.fromHeight(52),
        shape: const StadiumBorder(),
        textStyle: context.textStyles.labelLarge,
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        child: loading
            ? Row(
                key: const ValueKey('loading'),
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: colors.onAccent,
                    ),
                  ),
                  const SizedBox(width: Spacing.sm),
                  Flexible(
                    child: Text(
                      loadingLabel ?? label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              )
            : Row(
                key: const ValueKey('idle'),
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (iconData != null) ...[
                    const SizedBox(width: Spacing.xs),
                    Icon(iconData, size: 18),
                  ],
                ],
              ),
      ),
    );
  }
}
