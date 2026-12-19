import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/occasion_date.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_group.dart';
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
    final items = $(reservations)
        .where((r) => r.reservedBy == uid && r.isActive)
        .expand(
          (r) => Option.fromNullable(gifts[r.giftId])
              .filter((gift) => !gift.archived)
              .map(
                (gift) => ReservedItem(
                  gift: gift,
                  isBought: r.status is ReservationBought,
                ),
              )
              .match(() => const <ReservedItem>[], (item) => [item]),
        );
    Option<Person> person(String id) =>
        Option.fromNullable(everyone.where((p) => p.id == id).firstOrNull);
    final byGroup = <(String, String), List<ReservedItem>>{};
    for (final item in items) {
      byGroup.putIfAbsent(_key(item.gift), () => []).add(item);
    }
    final groups = byGroup.values.map((group) {
      final gift = group.first.gift;
      final recipient = person(gift.recipientId);
      final date = gift.occasion.flatMap(
        (occasion) => nextOccasionDate(
          occasion: occasion,
          birthday: recipient.flatMap((p) => p.birthday),
          today: today,
        ),
      );
      return ReservationGroup(
        recipient: recipient,
        occasion: gift.occasion,
        date: date,
        daysLeft: date.map((d) => d.difference(startOfDay(today)).inDays),
        items: [
          ...group.where((item) => !item.isBought),
          ...group.where((item) => item.isBought),
        ],
      );
    }).toList()..sort(_byDate);
    return ReservationsOverview(groups: groups);
  });

  static (String, String) _key(Gift gift) => (
    gift.recipientId,
    gift.occasion.match(
      () => 'none',
      (occasion) => switch (occasion) {
        BirthdayOccasion() => 'birthday',
        ChristmasOccasion() => 'christmas',
        OtherOccasion() => 'other',
      },
    ),
  );

  static int _byDate(ReservationGroup a, ReservationGroup b) =>
      switch ((a.daysLeft, b.daysLeft)) {
        (Some(value: final x), Some(value: final y)) => x.compareTo(y),
        (Some(), None()) => -1,
        (None(), Some()) => 1,
        (None(), None()) => _name(a).compareTo(_name(b)),
      };

  static String _name(ReservationGroup group) =>
      group.recipient.map((p) => p.displayName).getOrElse(() => '');
}
