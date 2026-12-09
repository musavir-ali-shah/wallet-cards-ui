import 'dart:async';

import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/layout/breakpoints.dart';
import 'package:wallet_cards_ui/core/router/app_routes.dart';
import 'package:wallet_cards_ui/features/shell/presentation/floating_nav_bar.dart';
import 'package:wallet_cards_ui/features/shell/presentation/side_nav.dart';

/// Picks the navigation style from the screen size. The tab contents come
/// from go_router's [StatefulNavigationShell], which keeps each tab's state.
class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  void _select(int index) {
    if (index == navigationShell.currentIndex) {
      // Tapping the active tab returns it to its first page.
      navigationShell.goBranch(index, initialLocation: true);
      return;
    }
    unawaited(HapticFeedback.selectionClick());
    navigationShell.goBranch(index);
  }

  @override
  Widget build(BuildContext context) {
    void openSend() => context.push(AppRoutes.send);
    final size = Breakpoints.of(context);

    if (size == ScreenSize.mobile) {
      return Scaffold(
        extendBody: true,
        body: navigationShell,
        bottomNavigationBar: FloatingNavBar(
          currentIndex: navigationShell.currentIndex,
          onSelect: _select,
          onSend: openSend,
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          SideNav(
            currentIndex: navigationShell.currentIndex,
            onSelect: _select,
            onSend: openSend,
            extended: size == ScreenSize.desktop,
          ),
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: Breakpoints.maxContentWidth,
                ),
                child: navigationShell,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
