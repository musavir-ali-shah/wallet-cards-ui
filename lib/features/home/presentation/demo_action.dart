import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Feedback for buttons that exist in the design but not in this demo.
void showDemoActionMessage(BuildContext context, String action) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(AppLocalizations.of(context).demoActionMessage(action)),
      ),
    );
}
