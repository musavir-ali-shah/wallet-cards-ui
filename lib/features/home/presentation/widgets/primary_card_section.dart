import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wallet_cards_ui/core/router/app_routes.dart';
import 'package:wallet_cards_ui/core/widgets/payment_card_view.dart';
import 'package:wallet_cards_ui/core/widgets/section_surface.dart';
import 'package:wallet_cards_ui/core/widgets/skeleton.dart';
import 'package:wallet_cards_ui/core/widgets/state_message.dart';
import 'package:wallet_cards_ui/features/wallet/presentation/wallet_providers.dart';

class PrimaryCardSection extends ConsumerWidget {
  const PrimaryCardSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final primaryCard = ref.watch(
      cardsProvider.select((cards) => cards.whenData((list) => list.first)),
    );

    return primaryCard.when(
      data: (card) => GestureDetector(
        onTap: () => context.go(AppRoutes.cards),
        child: PaymentCardView(card: card),
      ),
      loading: () => const Skeleton(
        child: AspectRatio(
          aspectRatio: PaymentCardView.aspectRatio,
          child: SkeletonFill(radius: 22),
        ),
      ),
      error: (_, _) => SectionSurface(
        child: StateMessage.error(
          context,
          onRetry: () => ref.invalidate(cardsProvider),
        ),
      ),
    );
  }
}
