import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_filter.dart';

class ReservedItem extends Equatable {
  const ReservedItem({
    required this.gift,
    required this.recipient,
    required this.status,
    required this.date,
    required this.daysLeft,
    this.reservedAt = const None(),
  });

  static const int _giveSoonDays = 1;

  final Gift gift;
  final Option<Person> recipient;
  final ReservationStatus status;
  final Option<DateTime> date;
  final Option<int> daysLeft;
  final Option<DateTime> reservedAt;

  bool matches(ReservationFilter filter) => switch (filter) {
    ToBuyReservations() => status is ReservationReserved,
    BoughtReservations() => status is ReservationBought,
    GivenReservations() => status is ReservationGiven,
  };

  bool get isToGiveNow =>
      status is ReservationBought &&
      daysLeft.match(() => false, (days) => days <= _giveSoonDays);

  @override
  List<Object?> get props => [
    gift,
    recipient,
    status,
    date,
    daysLeft,
    reservedAt,
  ];
}
