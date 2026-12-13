import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/layout/breakpoints.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/circle_icon_button.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Shared frame of the Send money screens: round back button, lime title in
/// the middle (as in the reference), scrolling body and an optional action
/// pinned to the bottom.
class SendScaffold extends StatelessWidget {
  const SendScaffold({
    required this.title,
    required this.onBack,
    required this.body,
    this.bottomAction,
    this.maxWidth = 560,
    super.key,
  });

  final String title;
  final VoidCallback onBack;
  final Widget body;
  final Widget? bottomAction;

  /// Phones use the full width; bigger screens keep the form readable.
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final pagePadding = Breakpoints.pagePadding(context);
    final action = bottomAction;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _Header(title: title, onBack: onBack, padding: pagePadding),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  pagePadding,
                  Spacing.md,
                  pagePadding,
                  Spacing.xl,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                    child: body,
                  ),
                ),
              ),
            ),
            if (action != null)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  pagePadding,
                  Spacing.xs,
                  pagePadding,
                  Spacing.md,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                    child: action,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.title,
    required this.onBack,
    required this.padding,
  });

  final String title;
  final VoidCallback onBack;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return Padding(
      padding: EdgeInsets.fromLTRB(padding, Spacing.md, padding, 0),
      child: Row(
        children: [
          CircleIconButton(
            icon: isRtl ? LucideIcons.arrowRight : LucideIcons.arrowLeft,
            tooltip: AppLocalizations.of(context).back,
            onPressed: onBack,
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.titleLarge?.copyWith(
                color: context.colors.accentText,
              ),
            ),
          ),
          // Balances the back button so the title stays truly centred.
          const SizedBox(width: 44),
        ],
      ),
    );
  }
}
