import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/circle_icon_button.dart';
import 'package:wallet_cards_ui/core/widgets/initials_avatar.dart';
import 'package:wallet_cards_ui/core/widgets/skeleton.dart';
import 'package:wallet_cards_ui/features/home/presentation/demo_action.dart';
import 'package:wallet_cards_ui/features/settings/presentation/settings_sheet.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

class HomeHeader extends ConsumerWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(profileProvider).value;

    return Row(
      children: [
        Semantics(
          button: true,
          label: l10n.openSettings,
          child: GestureDetector(
            onTap: () => showSettingsSheet(context),
            child: profile == null
                ? const Skeleton(child: SkeletonBox(height: 44, circle: true))
                : InitialsAvatar(name: profile.fullName),
          ),
        ),
        const SizedBox(width: Spacing.sm),
        Expanded(
          child: profile == null
              ? const Skeleton(
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: SkeletonBox(width: 140, height: 22),
                  ),
                )
              : _Greeting(name: profile.firstName),
        ),
        CircleIconButton(
          icon: LucideIcons.bell,
          tooltip: l10n.notifications,
          showBadge: true,
          onPressed: () => showDemoActionMessage(context, l10n.notifications),
        ),
      ],
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final full = l10n.greeting(name);
    final nameStart = full.indexOf(name);
    final style = context.textStyles.titleLarge;
    // Colour only the name lime, as in the reference ("Hi, Mehedi").
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: full.substring(0, nameStart)),
          TextSpan(
            text: name,
            style: TextStyle(color: context.colors.accentText),
          ),
          TextSpan(text: full.substring(nameStart + name.length)),
        ],
      ),
      style: style,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
