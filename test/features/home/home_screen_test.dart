import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/widgets/skeleton.dart';
import 'package:wallet_cards_ui/features/shell/presentation/floating_nav_bar.dart';
import 'package:wallet_cards_ui/features/shell/presentation/side_nav.dart';

import '../../helpers/pump_app.dart';

void main() {
  testWidgets('shows skeletons first, then the wallet content', (tester) async {
    await tester.pumpWalletApp();
    expect(find.byType(Skeleton), findsWidgets);

    await tester.finishLoading();
    expect(find.byType(Skeleton), findsNothing);
    expect(find.textContaining('Zara'), findsOneWidget);
    expect(find.text('•••• •••• •••• 3456'), findsOneWidget);
    expect(find.text('Transfer to Hamza Siddiqui'), findsOneWidget);
  });

  testWidgets('check balance reveals the primary card balance', (tester) async {
    await tester.pumpWalletApp();
    await tester.finishLoading();

    await tester.tap(find.text('Check balance'));
    await tester.pumpAndSettle();

    expect(find.text('Check balance'), findsNothing);
    expect(find.textContaining('Rs 248,560'), findsOneWidget);
  });

  testWidgets('eye button shows the full card number', (tester) async {
    await tester.pumpWalletApp();
    await tester.finishLoading();

    await tester.tap(find.byTooltip('Show card number'));
    await tester.pumpAndSettle();

    expect(find.text('4532 7812 9012 3456'), findsOneWidget);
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
      await tester.finishLoading();
      expect(tester.takeException(), isNull);

      final isMobile = size.width < 600;
      expect(
        find.byType(FloatingNavBar),
        isMobile ? findsOneWidget : findsNothing,
      );
      expect(find.byType(SideNav), isMobile ? findsNothing : findsOneWidget);
    });
  }

  testWidgets('switches to Arabic right-to-left', (tester) async {
    await tester.pumpWalletApp(size: const Size(320, 640), languageCode: 'ar');
    await tester.finishLoading();

    expect(tester.takeException(), isNull);
    expect(find.text('مرحبًا، Zara'), findsOneWidget);
    expect(find.text('آخر المعاملات'), findsOneWidget);
    final sectionDirection = Directionality.of(
      tester.element(find.text('آخر المعاملات')),
    );
    expect(sectionDirection, TextDirection.rtl);
  });
}
