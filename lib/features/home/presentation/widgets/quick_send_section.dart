import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/router/app_routes.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/demo_action.dart';
import 'package:wallet_cards_ui/core/widgets/initials_avatar.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/core/widgets/skeleton.dart';
import 'package:wallet_cards_ui/core/widgets/state_message.dart';
import 'package:wallet_cards_ui/features/wallet/domain/contact.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

const _avatarSize = 52.0;

class QuickSendSection extends ConsumerWidget {
  const QuickSendSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final contacts = ref.watch(contactsProvider);

    return SectionSurface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(title: l10n.quickSend),
          const SizedBox(height: Spacing.sm),
          contacts.when(
            data: (list) => _ContactStrip(contacts: list),
            loading: () => const _ContactStripSkeleton(),
            error: (_, _) => StateMessage.error(
              context,
              onRetry: () => ref.invalidate(contactsProvider),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactStrip extends StatelessWidget {
  const _ContactStrip({required this.contacts});

  final List<Contact> contacts;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.colors;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Bubble(
            label: l10n.addContact,
            onTap: () => showDemoActionMessage(context, l10n.addContact),
            avatar: Container(
              width: _avatarSize,
              height: _avatarSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: colors.stroke),
              ),
              child: Icon(LucideIcons.plus, color: colors.textPrimary),
            ),
          ),
          for (final contact in contacts)
            _Bubble(
              label: contact.firstName,
              onTap: () => context.push(AppRoutes.sendTo(contact.id)),
              avatar: InitialsAvatar(name: contact.name, diameter: _avatarSize),
            ),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({
    required this.avatar,
    required this.label,
    required this.onTap,
  });

  final Widget avatar;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Radii.tile),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Spacing.xs,
            vertical: Spacing.xxs,
          ),
          child: Column(
            children: [
              avatar,
              const SizedBox(height: Spacing.xs),
              Text(
                label,
                style: context.textStyles.labelMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactStripSkeleton extends StatelessWidget {
  const _ContactStripSkeleton();

  @override
  Widget build(BuildContext context) {
    return Skeleton(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        child: Row(
          children: [
            for (var i = 0; i < 6; i++)
              const Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Spacing.xs,
                  vertical: Spacing.xxs,
                ),
                child: Column(
                  children: [
                    SkeletonBox(height: _avatarSize, circle: true),
                    SizedBox(height: Spacing.xs),
                    SkeletonBox(width: 40, height: 10),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
