import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/router/app_routes.dart';
import 'package:wallet_cards_ui/features/home/presentation/home_screen.dart';
import 'package:wallet_cards_ui/features/send/presentation/choose_card_screen.dart';
import 'package:wallet_cards_ui/features/send/presentation/payment_sent_screen.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_details_screen.dart';

import '../../helpers/pump_app.dart';

extension on WidgetTester {
  Future<void> openSend([String location = AppRoutes.send]) async {
    // Not awaited: push() completes only when the pushed route is popped.
    unawaited(GoRouter.of(element(find.byType(HomeScreen))).push(location));
    await finishLoading();
  }

  Future<void> tapText(String text) async {
    await ensureVisible(find.text(text).last);
    await tap(find.text(text).last);
    await pumpAndSettle();
  }

  /// Picks the USD card, so amounts in the tests are simple.
  Future<void> continueWithUsdCard() async {
    await tapText('Payoneer');
    await tapText('Continue');
    await finishLoading();
  }
}

void main() {
  testWidgets('sends money end to end and lands on the receipt', (
    tester,
  ) async {
    await tester.pumpWalletApp();
    await tester.finishLoading();
    await tester.openSend();
    expect(find.text('Choose wallet'), findsOneWidget);

    await tester.continueWithUsdCard();
    expect(find.byType(SendDetailsScreen), findsOneWidget);

    await tester.tapText('Choose recipient');
    await tester.tapText('Omar Farooq');
    expect(find.text('Transfer to Omar'), findsOneWidget);

    await tester.tapText(r'$100');
    await tester.tapText('Review transfer');
    expect(find.text('Confirm transfer'), findsOneWidget);

    await tester.tap(find.text(r'Send $100.00'));
    await tester.pump();
    expect(find.text('Sending'), findsOneWidget);
    await tester.finishLoading();

    expect(find.byType(PaymentSentScreen), findsOneWidget);
    expect(find.text('Payment sent'), findsOneWidget);
    expect(find.textContaining(r'$3,320'), findsOneWidget);
    expect(find.text('Omar Farooq'), findsOneWidget);

    await tester.tapText('Back to Home');
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Transfer to Omar Farooq'), findsOneWidget);
  });

  testWidgets('an amount above the balance shows an error and blocks review', (
    tester,
  ) async {
    await tester.pumpWalletApp();
    await tester.finishLoading();
    await tester.openSend(AppRoutes.sendTo('c-ayesha'));
    await tester.continueWithUsdCard();

    // Started from Quick send, so the recipient is already chosen.
    expect(find.text('Transfer to Ayesha'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, '9999');
    await tester.pumpAndSettle();

    expect(find.text("That's more than this card's balance."), findsOneWidget);
    final review = tester.widget<FilledButton>(
      find.ancestor(
        of: find.text('Review transfer'),
        matching: find.byType(FilledButton),
      ),
    );
    expect(review.onPressed, isNull);
  });

  group('every step fits without overflow', () {
    const sizes = {
      'small phone': Size(320, 640),
      'tablet': Size(820, 1180),
      'desktop': Size(1440, 900),
    };
    for (final MapEntry(key: name, value: size) in sizes.entries) {
      for (final language in ['en', 'ar']) {
        testWidgets('$name, $language', (tester) async {
          await tester.pumpWalletApp(size: size, languageCode: language);
          await tester.finishLoading();
          await tester.openSend(AppRoutes.sendTo('c-hamza'));
          expect(find.byType(ChooseCardScreen), findsOneWidget);

          await tester.tap(find.byType(FilledButton).last);
          await tester.finishLoading();
          expect(find.byType(SendDetailsScreen), findsOneWidget);

          await tester.enterText(find.byType(TextField).first, '25');
          await tester.pumpAndSettle();
          final review = find.byType(FilledButton).last;
          await tester.ensureVisible(review);
          await tester.tap(review);
          await tester.pumpAndSettle();

          await tester.tap(find.byType(FilledButton).last);
          await tester.finishLoading();
          expect(find.byType(PaymentSentScreen), findsOneWidget);
        });
      }
    }
  });
}
