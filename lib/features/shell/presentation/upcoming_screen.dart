import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/widgets/state_message.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Stand-in for screens that are built in later steps. Each one is replaced
/// by its real screen and this file is removed once all screens exist.
class UpcomingScreen extends StatelessWidget {
  const UpcomingScreen({required this.screenName, super.key});

  final String Function(AppLocalizations) screenName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: context.canPop()
          ? AppBar(
              backgroundColor: Colors.transparent,
              leading: BackButton(onPressed: context.pop),
            )
          : null,
      body: Center(
        child: StateMessage(
          icon: LucideIcons.layoutDashboard,
          title: l10n.upcomingTitle(screenName(l10n)),
          message: l10n.upcomingMessage,
        ),
      ),
    );
  }
}
