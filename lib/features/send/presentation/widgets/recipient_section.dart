import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/app_typography.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/initials_avatar.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/core/widgets/skeleton.dart';
import 'package:wallet_cards_ui/core/widgets/state_message.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_money_controller.dart';
import 'package:wallet_cards_ui/features/send/presentation/widgets/contact_picker_sheet.dart';
import 'package:wallet_cards_ui/features/wallet/domain/contact.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// "Send to": the chosen person with a Change button, or a prompt to pick
/// one.
class RecipientSection extends ConsumerWidget {
  const RecipientSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final recipient = ref.watch(sendRecipientProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.sendTo, style: context.textStyles.titleSmall),
        const SizedBox(height: Spacing.sm),
        recipient.when(
          data: (contact) => contact == null
              ? const _ChooseRecipientTile()
              : _RecipientTile(contact: contact),
          loading: () => const Skeleton(
            child: SkeletonBox(height: 72, radius: Radii.tile),
          ),
          error: (_, _) => SectionSurface(
            child: StateMessage.error(
              context,
              onRetry: () => ref.invalidate(contactsProvider),
            ),
          ),
        ),
      ],
    );
  }
}

class _RecipientTile extends StatelessWidget {
  const _RecipientTile({required this.contact});

  final Contact contact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final styles = context.textStyles;
    return SectionSurface(
      padding: const EdgeInsets.all(Spacing.sm),
      child: Row(
        children: [
          InitialsAvatar(name: contact.name),
          const SizedBox(width: Spacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.transferTo(contact.firstName),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: styles.titleSmall,
                ),
                const SizedBox(height: Spacing.xxs),
                Text(
                  contact.accountNumber,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textDirection: TextDirection.ltr,
                  style: AppTypography.tabular(styles.bodySmall!),
                ),
              ],
            ),
          ),
          const SizedBox(width: Spacing.xs),
          OutlinedButton(
            onPressed: () => showContactPicker(context),
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.textPrimary,
              side: BorderSide(color: colors.stroke),
              shape: const StadiumBorder(),
              minimumSize: const Size(0, 40),
              padding: const EdgeInsets.symmetric(horizontal: Spacing.md),
              textStyle: styles.labelMedium,
            ),
            child: Text(l10n.change),
          ),
        ],
      ),
    );
  }
}

class _ChooseRecipientTile extends StatelessWidget {
  const _ChooseRecipientTile();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    final styles = context.textStyles;
    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radii.section),
        side: BorderSide(color: colors.stroke),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => showContactPicker(context),
        child: Padding(
          padding: const EdgeInsets.all(Spacing.sm),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: colors.stroke),
                ),
                child: Icon(LucideIcons.userPlus, color: colors.textPrimary),
              ),
              const SizedBox(width: Spacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.chooseRecipient, style: styles.titleSmall),
                    const SizedBox(height: Spacing.xxs),
                    Text(l10n.chooseRecipientHint, style: styles.bodySmall),
                  ],
                ),
              ),
              Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? LucideIcons.chevronLeft
                    : LucideIcons.chevronRight,
                color: colors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Opens the contact list. The picked contact is stored in the controller,
/// so this needs no return value.
Future<void> showContactPicker(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: 560),
    builder: (context) => const ContactPickerSheet(),
  );
}
