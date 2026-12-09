import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wallet_cards_ui/app.dart';
import 'package:wallet_cards_ui/features/settings/presentation/settings_controller.dart';
import 'package:wallet_cards_ui/features/wallet/data/mock_wallet_repository.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';

/// Fixed "now" so dates in widget tests never depend on the real clock.
final testNow = DateTime(2026, 12, 9, 18);

extension PumpApp on WidgetTester {
  /// Pumps the whole app at a given window size and language.
  Future<void> pumpWalletApp({
    Size size = const Size(390, 844),
    String languageCode = 'en',
  }) async {
    view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    addTearDown(view.reset);

    SharedPreferences.setMockInitialValues({
      'settings.languageCode': languageCode,
    });
    final prefs = await SharedPreferences.getInstance();

    await pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          walletRepositoryProvider.overrideWithValue(
            MockWalletRepository(
              latency: const Duration(milliseconds: 100),
              clock: () => testNow,
            ),
          ),
        ],
        child: const WalletApp(),
      ),
    );
  }

  /// Lets the fake network delay finish and animations settle.
  Future<void> finishLoading() async {
    await pump(const Duration(milliseconds: 150));
    await pumpAndSettle();
  }
}
