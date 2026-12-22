import 'package:equatable/equatable.dart';

sealed class ReservationFilter extends Equatable {
  const ReservationFilter();

  @override
  List<Object?> get props => const [];
}

final class ToBuyReservations extends ReservationFilter {
  const ToBuyReservations();
}

final class BoughtReservations extends ReservationFilter {
  const BoughtReservations();
}

final class GivenReservations extends ReservationFilter {
  const GivenReservations();
}
