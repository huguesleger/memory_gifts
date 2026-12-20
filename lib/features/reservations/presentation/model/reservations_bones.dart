import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/widgets/skeleton/entity_bones.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_group.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservations_overview.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';

final ReservationsOverview reservationsBones = ReservationsOverview(
  groups: List.generate(
    2,
    (group) => ReservationGroup(
      recipient: Some(bonePerson(group)),
      occasion: const Some(BirthdayOccasion()),
      date: Some(DateTime(2027, 9, 12)),
      daysLeft: const Some(40),
      items: List.generate(
        2,
        (item) =>
            ReservedItem(gift: boneGift(group * 2 + item), isBought: false),
      ),
    ),
  ),
);
