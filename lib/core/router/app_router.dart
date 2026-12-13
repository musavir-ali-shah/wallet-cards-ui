import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wallet_cards_ui/core/router/app_routes.dart';
import 'package:wallet_cards_ui/features/cards/presentation/cards_screen.dart';
import 'package:wallet_cards_ui/features/home/presentation/home_screen.dart';
import 'package:wallet_cards_ui/features/send/presentation/choose_card_screen.dart';
import 'package:wallet_cards_ui/features/send/presentation/payment_sent_screen.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_details_screen.dart';
import 'package:wallet_cards_ui/features/send/presentation/send_money_controller.dart';
import 'package:wallet_cards_ui/features/shell/presentation/app_shell.dart';
import 'package:wallet_cards_ui/features/shell/presentation/upcoming_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.cards,
                builder: (context, state) => const CardsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.statistics,
                builder: (context, state) =>
                    UpcomingScreen(screenName: (l) => l.navStatistics),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.exchange,
                builder: (context, state) =>
                    UpcomingScreen(screenName: (l) => l.navExchange),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.send,
        builder: (context, state) =>
            ChooseCardScreen(initialContactId: state.uri.queryParameters['to']),
        routes: [
          // Opened directly (e.g. a browser refresh) there is no draft to
          // show, so these steps send the user back to the first one.
          GoRoute(
            path: 'details',
            redirect: (context, state) =>
                ref.read(sendMoneyControllerProvider).cardId == null
                ? AppRoutes.send
                : null,
            builder: (context, state) => const SendDetailsScreen(),
          ),
          GoRoute(
            path: 'done',
            redirect: (context, state) =>
                ref.read(sendMoneyControllerProvider).receipt == null
                ? AppRoutes.send
                : null,
            builder: (context, state) => const PaymentSentScreen(),
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
