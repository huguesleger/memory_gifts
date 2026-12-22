import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/reservations/presentation/cubit/reservations_cubit.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_filter.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservations_overview.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservation_tab.dart';

class ReservationTabs extends StatelessWidget {
  const ReservationTabs({
    super.key,
    required this.overview,
    required this.selected,
  });

  static const List<ReservationFilter> _filters = [
    ToBuyReservations(),
    BoughtReservations(),
    GivenReservations(),
  ];

  final ReservationsOverview overview;
  final ReservationFilter selected;

  String _label(ReservationFilter filter) => switch (filter) {
    ToBuyReservations() => t.reservations.tabToBuy,
    BoughtReservations() => t.reservations.tabBought,
    GivenReservations() => t.reservations.tabGiven,
  };

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.xs + 2),
    decoration: BoxDecoration(
      color: AppColors.violet100,
      borderRadius: AppRadius.cardBorder,
    ),
    child: Row(
      children: [
        for (final filter in _filters)
          Expanded(
            child: ReservationTab(
              label: _label(filter),
              count: overview.count(filter),
              isSelected: filter == selected,
              onTap: () => context.read<ReservationsCubit>().select(filter),
            ),
          ),
      ],
    ),
  );
}
