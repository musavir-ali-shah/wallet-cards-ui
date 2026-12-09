import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/router/app_routes.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/features/home/presentation/demo_action.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Send / Request / Payment / More row.
class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SectionSurface(
      padding: const EdgeInsets.symmetric(
        vertical: Spacing.md,
        horizontal: Spacing.xs,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ActionButton(
            icon: LucideIcons.arrowUpRight,
            label: l10n.actionSend,
            onTap: () => context.push(AppRoutes.send),
          ),
          _ActionButton(
            icon: LucideIcons.arrowDownLeft,
            label: l10n.actionRequest,
            onTap: () => showDemoActionMessage(context, l10n.actionRequest),
          ),
          _ActionButton(
            icon: LucideIcons.qrCode,
            label: l10n.actionPayment,
            onTap: () => showDemoActionMessage(context, l10n.actionPayment),
          ),
          _ActionButton(
            icon: LucideIcons.ellipsis,
            label: l10n.actionMore,
            onTap: () => showDemoActionMessage(context, l10n.actionMore),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Expanded(
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(Radii.tile),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: Spacing.xxs),
            child: Column(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colors.surfaceRaised,
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.stroke),
                  ),
                  child: Icon(icon, size: 20, color: colors.textPrimary),
                ),
                const SizedBox(height: Spacing.xs),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.labelMedium?.copyWith(
                    color: colors.textSecondary,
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
