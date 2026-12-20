import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/reservations/presentation/cubit/reservations_cubit.dart';
import 'package:memory_gifts/features/reservations/presentation/cubit/reservations_state.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservation_filters.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservation_group_section.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservations_empty.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservations_header.dart';

class ReservationsScreen extends StatelessWidget {
  const ReservationsScreen({
    super.key,
    required this.state,
    this.isLoading = false,
  });

  static const double _bottomBarSpace = 120;

  final ReservationsLoaded state;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final groups = state.overview.visible(state.filter);
    return ColoredBox(
      color: AppColors.violet50,
      child: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: context.read<ReservationsCubit>().refreshPeople,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              0,
              AppSpacing.xl,
              0,
              _bottomBarSpace,
            ),
            children: [
              const Padding(
                padding: AppSpacing.paddingHorizontal,
                child: ReservationsHeader(),
              ),
              if (state.overview.isEmpty) ...[
                const SizedBox(height: AppSpacing.xl),
                const ReservationsEmpty(),
              ] else ...[
                const SizedBox(height: AppSpacing.l),
                AppSkeletonizer(
                  enabled: isLoading,
                  child: ReservationFilters(
                    overview: state.overview,
                    selected: state.filter,
                  ),
                ),
                const SizedBox(height: AppSpacing.l),
                if (groups.isEmpty)
                  Padding(
                    padding: AppSpacing.paddingAll,
                    child: Text(
                      t.reservations.filteredEmpty,
                      textAlign: TextAlign.center,
                      style: AppTypo.body,
                    ),
                  ),
                for (final (index, group) in groups.indexed)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      20,
                      0,
                      20,
                      AppSpacing.l + 4,
                    ),
                    child: AppSkeletonizer(
                      enabled: isLoading,
                      child: ReservationGroupSection(
                        group: group,
                        index: index,
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
