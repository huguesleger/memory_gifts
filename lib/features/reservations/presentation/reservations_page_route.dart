import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservations_bones.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/reservations/presentation/cubit/reservations_cubit.dart';
import 'package:memory_gifts/features/reservations/presentation/cubit/reservations_state.dart';
import 'package:memory_gifts/features/reservations/presentation/reservations_screen.dart';
import 'package:memory_gifts/core/widgets/error/error_view.dart';

class ReservationsPageRoute extends StatelessWidget {
  const ReservationsPageRoute({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) => BlocProvider(
    key: ValueKey(user.groupIds.join()),
    create: (context) => ReservationsCubit(
      uid: user.uid,
      groupIds: user.groupIds,
      peopleRepository: context.read(),
      giftRepository: context.read(),
    )..start(),
    child: BlocBuilder<ReservationsCubit, ReservationsState>(
      builder: (context, state) => switch (state) {
        ReservationsLoading() => ReservationsScreen(
          state: ReservationsLoaded(overview: reservationsBones),
          isLoading: true,
        ),
        final ReservationsLoaded loaded => ReservationsScreen(state: loaded),
        ReservationsFailed(:final failure) => ErrorView(
          failure: failure,
          onRetry: context.read<ReservationsCubit>().retry,
        ),
      },
    ),
  );
}
