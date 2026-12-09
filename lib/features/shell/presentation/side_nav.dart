import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/features/settings/presentation/settings_sheet.dart';
import 'package:wallet_cards_ui/features/shell/presentation/nav_destinations.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Vertical navigation for tablet (icons only) and desktop (icons + labels).
class SideNav extends StatelessWidget {
  const SideNav({
    required this.currentIndex,
    required this.onSelect,
    required this.onSend,
    required this.extended,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onSend;
  final bool extended;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    return Container(
      width: extended ? 240 : 88,
      decoration: BoxDecoration(
        color: colors.surface,
        border: BorderDirectional(end: BorderSide(color: colors.stroke)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.sm,
            vertical: Spacing.xl,
          ),
          child: Column(
            crossAxisAlignment: extended
                ? CrossAxisAlignment.stretch
                : CrossAxisAlignment.center,
            children: [
              _Wordmark(extended: extended),
              const SizedBox(height: Spacing.xxl),
              _SideItem(
                icon: LucideIcons.arrowUpRight,
                label: l10n.navSend,
                extended: extended,
                isPrimary: true,
                onTap: onSend,
              ),
              const SizedBox(height: Spacing.md),
              for (final (index, destination)
                  in NavDestination.all.indexed) ...[
                _SideItem(
                  icon: destination.icon,
                  label: destination.label(l10n),
                  extended: extended,
                  isActive: index == currentIndex,
                  onTap: () => onSelect(index),
                ),
                const SizedBox(height: Spacing.xxs),
              ],
              const Spacer(),
              _SideItem(
                icon: LucideIcons.settings2,
                label: l10n.settingsTitle,
                extended: extended,
                onTap: () => showSettingsSheet(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Wordmark extends StatelessWidget {
  const _Wordmark({required this.extended});

  final bool extended;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final style = context.textStyles.titleLarge;
    return Padding(
      padding: EdgeInsetsDirectional.only(start: extended ? Spacing.sm : 0),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: extended ? 'wallet' : 'w'),
            TextSpan(
              text: '.',
              style: TextStyle(color: colors.accentText),
            ),
          ],
        ),
        style: style,
        textDirection: TextDirection.ltr,
      ),
    );
  }
}

class _SideItem extends StatelessWidget {
  const _SideItem({
    required this.icon,
    required this.label,
    required this.extended,
    required this.onTap,
    this.isActive = false,
    this.isPrimary = false,
  });

  final IconData icon;
  final String label;
  final bool extended;
  final bool isActive;
  final bool isPrimary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final background = isPrimary
        ? colors.accent
        : (isActive ? colors.surfaceRaised : Colors.transparent);
    final foreground = isPrimary
        ? colors.onAccent
        : (isActive ? colors.textPrimary : colors.textSecondary);

    final content = extended
        ? Row(
            children: [
              Icon(
                icon,
                size: 20,
                color: isActive ? colors.accentText : foreground,
              ),
              const SizedBox(width: Spacing.sm),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyles.labelMedium?.copyWith(
                    color: foreground,
                    fontWeight: isActive || isPrimary
                        ? FontWeight.w600
                        : FontWeight.w500,
                  ),
                ),
              ),
            ],
          )
        : Icon(
            icon,
            size: 22,
            color: isActive ? colors.accentText : foreground,
          );

    return Tooltip(
      message: extended ? '' : label,
      child: Semantics(
        button: true,
        selected: isActive,
        label: label,
        excludeSemantics: true,
        child: Material(
          color: background,
          shape: extended ? const StadiumBorder() : const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.all(extended ? Spacing.sm : 14),
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}
