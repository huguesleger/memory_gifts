import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_group.dart';

String recipientName(ReservationGroup group) => group.recipient
    .map((person) => person.displayName.trim().split(' ').first)
    .getOrElse(() => t.reservations.someone);

String occasionLine(ReservationGroup group) => [
  group.occasion.match(
    () => t.reservations.noOccasion,
    (occasion) => switch (occasion) {
      BirthdayOccasion() => t.reservations.birthday,
      ChristmasOccasion() => t.reservations.christmas,
      OtherOccasion() => t.reservations.other,
    },
  ),
  ...group.date.match(() => const <String>[], (date) => [shortDate(date)]),
].join(' · ');
