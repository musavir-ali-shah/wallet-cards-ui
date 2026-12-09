import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Designed empty and error states: icon, title, one line of help and an
/// optional action.
class StateMessage extends StatelessWidget {
  const StateMessage({
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  factory StateMessage.error(BuildContext context, {VoidCallback? onRetry}) {
    final l10n = AppLocalizations.of(context);
    return StateMessage(
      icon: LucideIcons.refreshCw,
      title: l10n.errorTitle,
      message: l10n.errorMessage,
      actionLabel: l10n.retry,
      onAction: onRetry,
    );
  }

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final label = actionLabel;
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: Spacing.xl,
        horizontal: Spacing.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(Spacing.sm),
            decoration: BoxDecoration(
              color: colors.surfaceRaised,
              shape: BoxShape.circle,
              border: Border.all(color: colors.stroke),
            ),
            child: Icon(icon, size: 22, color: colors.textSecondary),
          ),
          const SizedBox(height: Spacing.sm),
          Text(
            title,
            style: context.textStyles.titleSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Spacing.xxs),
          Text(
            message,
            style: context.textStyles.bodySmall,
            textAlign: TextAlign.center,
          ),
          if (label != null) ...[
            const SizedBox(height: Spacing.md),
            OutlinedButton(
              onPressed: onAction,
              style: OutlinedButton.styleFrom(
                foregroundColor: colors.textPrimary,
                side: BorderSide(color: colors.stroke),
                shape: const StadiumBorder(),
                textStyle: context.textStyles.labelMedium,
              ),
              child: Text(label),
            ),
          ],
        ],
      ),
    );
  }
}
