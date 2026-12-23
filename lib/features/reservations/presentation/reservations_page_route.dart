import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/core/widgets/feedback/show_success.dart';
import 'package:memory_gifts/features/gift_given/presentation/open_gift_given.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_feedback.dart';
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
    child: BlocConsumer<ReservationsCubit, ReservationsState>(
      listenWhen: (previous, current) =>
          _feedback(previous) != _feedback(current),
      listener: (context, state) => _feedback(state).match(
        () {},
        (feedback) => switch (feedback) {
          MarkedBought() => showSuccess(context, t.reservations.boughtDone),
          MarkedGiven(:final given) => openGiftGiven(context, given),
          ActionFailed(:final failure) => showFailure(context, failure),
        },
      ),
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

  Option<ReservationFeedback> _feedback(ReservationsState state) =>
      switch (state) {
        final ReservationsLoaded loaded => loaded.feedback,
        ReservationsLoading() || ReservationsFailed() => const None(),
      };
}
