import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// The four tabs, in the same order as the router's shell branches.
/// "Send" is not a tab: it is the highlighted centre action.
class NavDestination {
  const NavDestination({required this.icon, required this.label});

  final IconData icon;
  final String Function(AppLocalizations) label;

  static final all = <NavDestination>[
    NavDestination(icon: LucideIcons.house, label: (l) => l.navHome),
    NavDestination(icon: LucideIcons.creditCard, label: (l) => l.navCards),
    NavDestination(
      icon: LucideIcons.chartNoAxesColumn,
      label: (l) => l.navStatistics,
    ),
    NavDestination(
      icon: LucideIcons.arrowLeftRight,
      label: (l) => l.navExchange,
    ),
  ];
}
