import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/reservations/presentation/cubit/reservations_cubit.dart';
import 'package:memory_gifts/features/reservations/presentation/cubit/reservations_state.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservation_tabs.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservations_empty.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservations_header.dart';
import 'package:memory_gifts/features/reservations/presentation/widgets/reservations_list.dart';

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
  Widget build(BuildContext context) => ColoredBox(
    color: AppColors.violet50,
    child: SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: context.read<ReservationsCubit>().refreshPeople,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.page,
            AppSpacing.xl,
            AppSpacing.page,
            _bottomBarSpace,
          ),
          children: [
            const ReservationsHeader(),
            const SizedBox(height: AppSpacing.l),
            if (state.overview.isEmpty)
              const ReservationsEmpty()
            else ...[
              AppSkeletonizer(
                enabled: isLoading,
                child: ReservationTabs(
                  overview: state.overview,
                  selected: state.filter,
                ),
              ),
              const SizedBox(height: AppSpacing.m + 4),
              AppSkeletonizer(
                enabled: isLoading,
                child: ReservationsList(state: state),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}
