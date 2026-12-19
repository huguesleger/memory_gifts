import 'package:equatable/equatable.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_filter.dart';

class ReservedItem extends Equatable {
  const ReservedItem({required this.gift, required this.isBought});

  final Gift gift;
  final bool isBought;

  bool matches(ReservationFilter filter) => switch (filter) {
    AllReservations() => true,
    ToBuyReservations() => !isBought,
    BoughtReservations() => isBought,
  };

  @override
  List<Object?> get props => [gift, isBought];
}
