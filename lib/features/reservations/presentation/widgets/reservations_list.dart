import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/reservations/presentation/cubit/reservations_cubit.dart';
import 'package:memory_gifts/features/reservations/presentation/cubit/reservations_state.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_filter.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/give_banner.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservation_card.dart';

class ReservationsList extends StatelessWidget {
  const ReservationsList({super.key, required this.state});

  final ReservationsLoaded state;

  String get _emptyLabel => switch (state.filter) {
    ToBuyReservations() => t.reservations.emptyToBuy,
    BoughtReservations() => t.reservations.emptyBought,
    GivenReservations() => t.reservations.emptyGiven,
  };

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ReservationsCubit>();
    final items = state.overview.visible(state.filter);
    final banners = state.filter == const ToBuyReservations()
        ? state.overview.toGiveNow
        : const [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        for (final item in banners)
          GiveBanner(
            item: item,
            isPending: state.isPending(item.gift.id),
            onGiven: () => cubit.markGiven(item.gift.id),
          ),
        if (items.isEmpty)
          Padding(
            padding: AppSpacing.paddingAll,
            child: Text(
              _emptyLabel,
              textAlign: TextAlign.center,
              style: AppTypo.body,
            ),
          ),
        for (final (index, item) in items.indexed)
          ReservationCard(
            item: item,
            index: index,
            isPending: state.isPending(item.gift.id),
            onBought: () => cubit.markBought(item.gift.id),
            onGiven: () => cubit.markGiven(item.gift.id),
          ),
      ],
    );
  }
}
