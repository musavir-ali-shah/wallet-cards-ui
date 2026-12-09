import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/theme/app_spacing.dart';
import 'package:wallet_cards_ui/core/theme/wallet_colors.dart';
import 'package:wallet_cards_ui/core/widgets/pill_segmented_control.dart';
import 'package:wallet_cards_ui/features/settings/presentation/settings_controller.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

Future<void> showSettingsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    constraints: const BoxConstraints(maxWidth: 520),
    builder: (_) => const SettingsSheet(),
  );
}

class SettingsSheet extends ConsumerWidget {
  const SettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(settingsControllerProvider);
    final controller = ref.read(settingsControllerProvider.notifier);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Spacing.lg,
          0,
          Spacing.lg,
          Spacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.settingsTitle, style: context.textStyles.titleLarge),
            const SizedBox(height: Spacing.xl),
            _SettingLabel(l10n.appearance),
            PillSegmentedControl<ThemeMode>(
              selected: settings.themeMode,
              onChanged: controller.setThemeMode,
              segments: [
                PillSegment(value: ThemeMode.system, label: l10n.themeSystem),
                PillSegment(value: ThemeMode.light, label: l10n.themeLight),
                PillSegment(value: ThemeMode.dark, label: l10n.themeDark),
              ],
            ),
            const SizedBox(height: Spacing.xl),
            _SettingLabel(l10n.language),
            PillSegmentedControl<String>(
              selected: settings.languageCode,
              onChanged: controller.setLanguage,
              segments: [
                PillSegment(value: 'en', label: l10n.languageEnglish),
                PillSegment(value: 'ar', label: l10n.languageArabic),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingLabel extends StatelessWidget {
  const _SettingLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: Spacing.xs),
    child: Text(
      text,
      style: context.textStyles.labelMedium?.copyWith(
        color: context.colors.textSecondary,
      ),
    ),
  );
}
