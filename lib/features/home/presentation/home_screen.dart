import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/layout/breakpoints.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/features/home/presentation/widgets/check_balance_bar.dart';
import 'package:wallet_cards_ui/features/home/presentation/widgets/home_header.dart';
import 'package:wallet_cards_ui/features/home/presentation/widgets/primary_card_section.dart';
import 'package:wallet_cards_ui/features/home/presentation/widgets/quick_actions.dart';
import 'package:wallet_cards_ui/features/home/presentation/widgets/quick_send_section.dart';
import 'package:wallet_cards_ui/features/home/presentation/widgets/recent_transactions_section.dart';

/// One column on phones; on wider screens the wallet sits on the left and
/// the transactions on the right.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pagePadding = Breakpoints.pagePadding(context);
    // With the floating nav, Scaffold.extendBody reports the nav's height as
    // bottom padding; adding it keeps the last item above the pill.
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final twoPane = constraints.maxWidth >= Breakpoints.twoPane;
            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                pagePadding,
                Spacing.md,
                pagePadding,
                Spacing.xl + bottomInset,
              ),
              child: twoPane
                  ? const _TwoPaneLayout()
                  : const _SingleColumnLayout(),
            );
          },
        ),
      ),
    );
  }
}

class _WalletColumn extends StatelessWidget {
  const _WalletColumn();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CheckBalanceBar(),
        SizedBox(height: Spacing.md),
        PrimaryCardSection(),
        SizedBox(height: Spacing.md),
        QuickActions(),
        SizedBox(height: Spacing.md),
        QuickSendSection(),
      ],
    );
  }
}

class _SingleColumnLayout extends StatelessWidget {
  const _SingleColumnLayout();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HomeHeader(),
        SizedBox(height: Spacing.xl),
        _WalletColumn(),
        SizedBox(height: Spacing.xl),
        RecentTransactionsSection(),
      ],
    );
  }
}

class _TwoPaneLayout extends StatelessWidget {
  const _TwoPaneLayout();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HomeHeader(),
        SizedBox(height: Spacing.xl),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 5, child: _WalletColumn()),
            SizedBox(width: Spacing.xl),
            Expanded(flex: 6, child: RecentTransactionsSection()),
          ],
        ),
      ],
    );
  }
}
