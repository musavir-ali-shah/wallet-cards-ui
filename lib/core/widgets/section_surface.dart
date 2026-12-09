import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';

/// The rounded, hairline-bordered panel used to group content.
class SectionSurface extends StatelessWidget {
  const SectionSurface({
    required this.child,
    this.padding = const EdgeInsets.all(Spacing.md),
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(Radii.section),
        border: Border.all(color: colors.stroke),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final label = actionLabel;
    return Row(
      children: [
        Expanded(child: Text(title, style: context.textStyles.titleMedium)),
        if (label != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              foregroundColor: colors.accentText,
              textStyle: context.textStyles.labelMedium,
              minimumSize: const Size(44, 36),
              padding: const EdgeInsets.symmetric(horizontal: Spacing.xs),
            ),
            child: Text(label),
          ),
      ],
    );
  }
}
