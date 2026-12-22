import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/widgets/skeleton/entity_bones.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservations_overview.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';

final ReservationsOverview reservationsBones = ReservationsOverview(
  items: List.generate(
    3,
    (index) => ReservedItem(
      gift: boneGift(index),
      recipient: Some(bonePerson(index)),
      status: const ReservationReserved(),
      date: Some(DateTime(2027, 9, 12)),
      daysLeft: const Some(40),
    ),
  ),
);
