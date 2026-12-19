sealed class ReservationFilter {
  const ReservationFilter();
}

final class AllReservations extends ReservationFilter {
  const AllReservations();
}

final class ToBuyReservations extends ReservationFilter {
  const ToBuyReservations();
}

final class BoughtReservations extends ReservationFilter {
  const BoughtReservations();
}
