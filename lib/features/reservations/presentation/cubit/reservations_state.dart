import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_feedback.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_filter.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservations_overview.dart';

sealed class ReservationsState extends Equatable {
  const ReservationsState();

  @override
  List<Object?> get props => const [];
}

final class ReservationsLoading extends ReservationsState {
  const ReservationsLoading();
}

final class ReservationsLoaded extends ReservationsState {
  const ReservationsLoaded({
    required this.overview,
    this.filter = const ToBuyReservations(),
    this.pendingIds = const [],
    this.feedback = const None(),
  });

  final ReservationsOverview overview;
  final ReservationFilter filter;
  final List<String> pendingIds;
  final Option<ReservationFeedback> feedback;

  bool isPending(String giftId) => pendingIds.contains(giftId);

  ReservationsLoaded copyWith({
    ReservationsOverview? overview,
    ReservationFilter? filter,
    List<String>? pendingIds,
    Option<ReservationFeedback>? feedback,
  }) => ReservationsLoaded(
    overview: overview ?? this.overview,
    filter: filter ?? this.filter,
    pendingIds: pendingIds ?? this.pendingIds,
    feedback: feedback ?? this.feedback,
  );

  @override
  List<Object?> get props => [overview, filter, pendingIds, feedback];
}

final class ReservationsFailed extends ReservationsState {
  const ReservationsFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
