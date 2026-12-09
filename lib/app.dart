import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/router/app_router.dart';
import 'package:wallet_cards_ui/core/theme/app_theme.dart';
import 'package:wallet_cards_ui/features/settings/presentation/settings_controller.dart';
import 'package:wallet_cards_ui/l10n/generated/app_localizations.dart';

class WalletApp extends ConsumerWidget {
  const WalletApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsControllerProvider);
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(Brightness.light, arabic: settings.isArabic),
      darkTheme: AppTheme.build(Brightness.dark, arabic: settings.isArabic),
      themeMode: settings.themeMode,
      locale: settings.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      // Material delegates come from material_ui; the generated
      // AppLocalizations.localizationsDelegates would pull in the deprecated
      // flutter/material ones instead.
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      routerConfig: router,
    );
  }
}
