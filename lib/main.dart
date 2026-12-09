import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wallet_cards_ui/app.dart';
import 'package:wallet_cards_ui/features/settings/presentation/settings_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Dates use Latin digits in Arabic too, to match the amounts.
  DateFormat.useNativeDigitsByDefaultFor('ar', false);
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const WalletApp(),
    ),
  );
}
