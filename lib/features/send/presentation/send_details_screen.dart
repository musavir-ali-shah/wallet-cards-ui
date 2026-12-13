import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/layout/breakpoints.dart';
import 'package:wallet_cards_ui/core/router/app_routes.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/primary_button.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/core/widgets/skeleton.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_money_controller.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/amount_section.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/confirm_transfer_sheet.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/note_section.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/recipient_section.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/send_scaffold.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/transfer_summary.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Step 2 of Send money: who, how much, and an optional note. On wide
/// screens a live summary with the action sits beside the form.
class SendDetailsScreen extends ConsumerWidget {
  const SendDetailsScreen({super.key});

  static const _formWidth = 560.0;
  static const _summaryWidth = 340.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final pagePadding = Breakpoints.pagePadding(context);
    final available = MediaQuery.sizeOf(context).width - pagePadding * 2;
    final twoPane = available >= _formWidth + Spacing.xl + _summaryWidth;

    return SendScaffold(
      title: l10n.navSend,
      onBack: context.pop,
      maxWidth: twoPane ? _formWidth + Spacing.xl + _summaryWidth : _formWidth,
      body: twoPane
          ? const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _Form()),
                SizedBox(width: Spacing.xl),
                SizedBox(width: _summaryWidth, child: _SummaryPanel()),
              ],
            )
          : const _Form(),
      bottomAction: twoPane ? null : const _ReviewButton(),
    );
  }
}

class _Form extends ConsumerWidget {
  const _Form();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final card = ref.watch(sendCardProvider).value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const RecipientSection(),
        const SizedBox(height: Spacing.xl),
        if (card == null)
          const Skeleton(child: SkeletonBox(height: 220, radius: Radii.section))
        else
          // Keyed by card so switching card resets the field to its currency.
          AmountSection(key: ValueKey(card.id), card: card),
        const SizedBox(height: Spacing.xl),
        const NoteSection(),
      ],
    );
  }
}

class _SummaryPanel extends StatelessWidget {
  const _SummaryPanel();

  @override
  Widget build(BuildContext context) {
    return SectionSurface(
      padding: const EdgeInsets.all(Spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppLocalizations.of(context).reviewTransfer,
            style: context.textStyles.titleMedium,
          ),
          const SizedBox(height: Spacing.sm),
          const TransferSummary(),
          const SizedBox(height: Spacing.lg),
          const _ReviewButton(),
        ],
      ),
    );
  }
}

class _ReviewButton extends ConsumerWidget {
  const _ReviewButton();

  Future<void> _review(BuildContext context) async {
    FocusScope.of(context).unfocus();
    final sent = await showConfirmTransferSheet(context);
    if (!sent || !context.mounted) return;
    // Fire and forget: navigation must not wait on the platform channel.
    unawaited(HapticFeedback.mediumImpact());
    context.pushReplacement(AppRoutes.sendDone);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canReview = ref.watch(canReviewTransferProvider);
    return PrimaryButton(
      label: AppLocalizations.of(context).reviewTransfer,
      onPressed: canReview ? () => _review(context) : null,
    );
  }
}
