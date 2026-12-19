import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/reservations/presentation/cubit/reservations_cubit.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_filter.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservations_overview.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/filter_button.dart';

class ReservationFilters extends StatelessWidget {
  const ReservationFilters({
    super.key,
    required this.overview,
    required this.selected,
  });

  final ReservationsOverview overview;
  final ReservationFilter selected;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ReservationsCubit>();
    String label(ReservationFilter filter) {
      final n = overview.count(filter);
      return switch (filter) {
        AllReservations() => t.reservations.all(n: n),
        ToBuyReservations() => t.reservations.toBuy(n: n),
        BoughtReservations() => t.reservations.bought(n: n),
      };
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: AppSpacing.paddingHorizontal,
      child: Row(
        children: [
          for (final (index, filter) in const <ReservationFilter>[
            AllReservations(),
            ToBuyReservations(),
            BoughtReservations(),
          ].indexed) ...[
            if (index > 0) const SizedBox(width: AppSpacing.s + 2),
            FilterButton(
              label: label(filter),
              isSelected: filter.runtimeType == selected.runtimeType,
              onTap: () => cubit.select(filter),
            ),
          ],
        ],
      ),
    );
  }
}
