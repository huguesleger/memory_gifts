import 'package:equatable/equatable.dart';
import 'package:memory_gifts/core/failures/failure.dart';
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
    this.filter = const AllReservations(),
  });

  final ReservationsOverview overview;
  final ReservationFilter filter;

  ReservationsLoaded copyWith({
    ReservationsOverview? overview,
    ReservationFilter? filter,
  }) => ReservationsLoaded(
    overview: overview ?? this.overview,
    filter: filter ?? this.filter,
  );

  @override
  List<Object?> get props => [overview, filter];
}

final class ReservationsFailed extends ReservationsState {
  const ReservationsFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
