import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/router/app_routes.dart';
import 'package:wallet_cards_ui/core/widgets/skeleton.dart';
import 'package:wallet_cards_ui/features/cards/presentation/cards_screen.dart';
import 'package:wallet_cards_ui/features/home/presentation/home_screen.dart';

import '../../helpers/pump_app.dart';

extension on WidgetTester {
  /// Opens the Cards tab through the router, so it works with any nav style.
  Future<void> openCards() async {
    GoRouter.of(element(find.byType(HomeScreen))).go(AppRoutes.cards);
    await pump();
  }

  /// Taps the strip of a card that peeks out above the front card. Its
  /// centre is hidden under the front card, just like for a real user.
  Future<void> tapCardBehind(String bank) async {
    final card = find.bySemanticsLabel('Show $bank card');
    final topLeft = getTopLeft(card);
    await tapAt(topLeft + Offset(getSize(card).width / 2, 6));
    await pumpAndSettle();
  }
}

void main() {
  // A function: semantics finders need the test binding, which exists only
  // inside a test. Prefix match, because the label merges with the card text.
  Finder frontCard() => find.bySemanticsLabel(RegExp('^Show card back'));

  testWidgets('shows a skeleton, then the deck and front card details', (
    tester,
  ) async {
    await tester.pumpWalletApp();
    await tester.openCards();
    expect(find.byType(CardsScreen), findsOneWidget);
    expect(find.byType(Skeleton), findsWidgets);

    await tester.finishLoading();
    expect(find.byType(Skeleton), findsNothing);
    expect(find.text('My cards'), findsOneWidget);
    expect(find.text('3 cards'), findsOneWidget);
    expect(find.text('Meezan Bank'), findsOneWidget);
    expect(find.textContaining('Rs 248,560'), findsOneWidget);
    expect(find.text('Monthly limit'), findsOneWidget);
  });

  testWidgets('tapping a card behind brings it to the front', (tester) async {
    await tester.pumpWalletApp();
    await tester.openCards();
    await tester.finishLoading();

    await tester.tapCardBehind('Emirates NBD');

    expect(find.text('Emirates NBD'), findsOneWidget);
    expect(find.textContaining('AED 12,840'), findsOneWidget);
    expect(find.bySemanticsLabel('Show Meezan Bank card'), findsOneWidget);
  });

  testWidgets('swiping the front card moves to the next one', (tester) async {
    await tester.pumpWalletApp();
    await tester.openCards();
    await tester.finishLoading();

    await tester.fling(frontCard(), const Offset(-300, 0), 1200);
    await tester.pumpAndSettle();

    expect(find.text('Emirates NBD'), findsOneWidget);
  });

  testWidgets('tapping the front card flips it to show the CVV', (
    tester,
  ) async {
    await tester.pumpWalletApp();
    await tester.openCards();
    await tester.finishLoading();
    expect(find.text('482'), findsNothing);

    await tester.tap(frontCard());
    await tester.pumpAndSettle();

    expect(find.text('482'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^Show card front')), findsOneWidget);
  });

  testWidgets('freezing a card disables the other controls', (tester) async {
    await tester.pumpWalletApp();
    await tester.openCards();
    await tester.finishLoading();

    await tester.ensureVisible(find.text('Freeze card'));
    await tester.tap(find.text('Freeze card'));
    await tester.finishLoading();

    // Status chip and the overlay on the card.
    expect(find.text('Frozen'), findsNWidgets(2));
    final switches = tester.widgetList<Switch>(find.byType(Switch)).toList();
    expect(switches.first.value, isTrue);
    expect(switches.skip(1).every((s) => s.onChanged == null), isTrue);
  });

  testWidgets('warns when a card is close to its monthly limit', (
    tester,
  ) async {
    await tester.pumpWalletApp();
    await tester.openCards();
    await tester.finishLoading();
    expect(find.textContaining('close to this card'), findsNothing);

    await tester.tapCardBehind('Payoneer');

    expect(find.text('86% used'), findsOneWidget);
    expect(find.textContaining('close to this card'), findsOneWidget);
  });

  const sizes = {
    'small phone': Size(320, 640),
    'phone': Size(390, 844),
    'tablet': Size(768, 1024),
    'desktop': Size(1440, 900),
  };

  for (final MapEntry(key: name, value: size) in sizes.entries) {
    testWidgets('lays out without overflow on $name', (tester) async {
      await tester.pumpWalletApp(size: size);
      await tester.openCards();
      await tester.pump();
      expect(tester.takeException(), isNull, reason: 'skeleton');

      await tester.finishLoading();
      expect(tester.takeException(), isNull);
      expect(find.text('Card controls'), findsOneWidget);
    });
  }

  testWidgets('works in Arabic on a small phone', (tester) async {
    await tester.pumpWalletApp(size: const Size(320, 640), languageCode: 'ar');
    await tester.openCards();
    await tester.finishLoading();

    expect(tester.takeException(), isNull);
    expect(find.text('بطاقاتي'), findsOneWidget);
    expect(find.text('3 بطاقات'), findsOneWidget);
  });
}
