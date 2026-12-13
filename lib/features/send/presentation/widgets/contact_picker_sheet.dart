import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/app_typography.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/initials_avatar.dart';
import 'package:wallet_cards_ui/core/widgets/skeleton.dart';
import 'package:wallet_cards_ui/core/widgets/state_message.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_money_controller.dart';
import 'package:wallet_cards_ui/features/wallet/domain/contact.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

/// Bottom sheet listing contacts; tapping one picks it and closes the sheet.
class ContactPickerSheet extends ConsumerWidget {
  const ContactPickerSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final contacts = ref.watch(contactsProvider);
    final selectedId = ref.watch(
      sendMoneyControllerProvider.select((draft) => draft.contactId),
    );
    final maxHeight = MediaQuery.sizeOf(context).height * 0.7;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              Spacing.lg,
              0,
              Spacing.lg,
              Spacing.sm,
            ),
            child: Text(
              l10n.chooseRecipient,
              style: context.textStyles.titleMedium,
            ),
          ),
          Flexible(
            child: contacts.when(
              data: (list) => list.isEmpty
                  ? StateMessage(
                      icon: LucideIcons.users,
                      title: l10n.noContactsTitle,
                      message: l10n.noContactsMessage,
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      padding: const EdgeInsets.fromLTRB(
                        Spacing.sm,
                        0,
                        Spacing.sm,
                        Spacing.lg,
                      ),
                      itemCount: list.length,
                      itemBuilder: (context, index) => _ContactRow(
                        contact: list[index],
                        selected: list[index].id == selectedId,
                        onTap: () {
                          ref
                              .read(sendMoneyControllerProvider.notifier)
                              .chooseContact(list[index].id);
                          Navigator.of(context).pop();
                        },
                      ),
                    ),
              loading: () => const _ContactListSkeleton(),
              error: (_, _) => StateMessage.error(
                context,
                onRetry: () => ref.invalidate(contactsProvider),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.contact,
    required this.selected,
    required this.onTap,
  });

  final Contact contact;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final styles = context.textStyles;
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Radii.tile),
        child: Padding(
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
                      contact.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: styles.titleSmall,
                    ),
                    const SizedBox(height: Spacing.xxs),
                    Text(
                      contact.accountNumber,
                      textDirection: TextDirection.ltr,
                      style: AppTypography.tabular(styles.bodySmall!),
                    ),
                  ],
                ),
              ),
              if (selected)
                Icon(LucideIcons.check, color: colors.accentText, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactListSkeleton extends StatelessWidget {
  const _ContactListSkeleton();

  @override
  Widget build(BuildContext context) {
    return Skeleton(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Spacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < 4; i++)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: Spacing.sm),
                child: Row(
                  children: [
                    SkeletonBox(height: 44, circle: true),
                    SizedBox(width: Spacing.sm),
                    Expanded(child: SkeletonBox(height: 14)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
