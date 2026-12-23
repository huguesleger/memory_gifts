import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/occasion_date.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservations_overview.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';

class ReservationsSources {
  const ReservationsSources({
    this.people = const None(),
    this.gifts = const None(),
    this.reservations = const None(),
  });

  final Option<List<Person>> people;
  final Option<List<Gift>> gifts;
  final Option<List<Reservation>> reservations;

  ReservationsSources copyWith({
    Option<List<Person>>? people,
    Option<List<Gift>>? gifts,
    Option<List<Reservation>>? reservations,
  }) => ReservationsSources(
    people: people ?? this.people,
    gifts: gifts ?? this.gifts,
    reservations: reservations ?? this.reservations,
  );

  Option<ReservationsOverview> overview({
    required String uid,
    required DateTime today,
  }) => Option.Do(($) {
    final everyone = $(people);
    final gifts = {for (final gift in $(this.gifts)) gift.id: gift};
    Option<Person> person(String id) =>
        Option.fromNullable(everyone.where((p) => p.id == id).firstOrNull);
    ReservedItem item(Reservation reservation, Gift gift) {
      final recipient = person(gift.recipientId);
      final date = gift.occasion.flatMap(
        (occasion) => nextOccasionDate(
          occasion: occasion,
          birthday: recipient.flatMap((p) => p.birthday),
          today: today,
        ),
      );
      return ReservedItem(
        gift: gift,
        recipient: recipient,
        status: reservation.status,
        date: date,
        daysLeft: date.map((d) => d.difference(startOfDay(today)).inDays),
        reservedAt: reservation.reservedAt,
      );
    }

    final items = $(reservations)
        .where((r) => r.reservedBy == uid)
        .expand(
          (r) => Option.fromNullable(gifts[r.giftId])
              .filter((gift) => !gift.archived || !r.isActive)
              .map((gift) => item(r, gift))
              .match(() => const <ReservedItem>[], (item) => [item]),
        )
        .toList();
    return ReservationsOverview(items: items..sort(_byDate));
  });

  static int _byDate(ReservedItem a, ReservedItem b) =>
      switch ((a.daysLeft, b.daysLeft)) {
        (Some(value: final x), Some(value: final y)) =>
          x == y ? _byTitle(a, b) : x.compareTo(y),
        (Some(), None()) => -1,
        (None(), Some()) => 1,
        (None(), None()) => _byTitle(a, b),
      };

  static int _byTitle(ReservedItem a, ReservedItem b) =>
      a.gift.title.compareTo(b.gift.title);
}
