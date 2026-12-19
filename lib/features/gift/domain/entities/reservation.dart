import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

sealed class ReservationStatus {
  const ReservationStatus();
}

final class ReservationReserved extends ReservationStatus {
  const ReservationReserved();
}

final class ReservationBought extends ReservationStatus {
  const ReservationBought();
}

final class ReservationGiven extends ReservationStatus {
  const ReservationGiven();
}

class Reservation extends Equatable {
  const Reservation({
    required this.giftId,
    required this.status,
    required this.reservedBy,
    required this.reservedAt,
  });

  final String giftId;
  final ReservationStatus status;
  final String reservedBy;
  final Option<DateTime> reservedAt;

  bool get isActive => status is! ReservationGiven;

  @override
  List<Object?> get props => [giftId, status, reservedBy, reservedAt];
}
