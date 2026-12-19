import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';
import 'package:memory_gifts/features/person/presentation/model/person_overview.dart';

class PersonSources {
  const PersonSources({
    this.people = const None(),
    this.gifts = const None(),
    this.reservations = const None(),
  });

  final Option<List<Person>> people;
  final Option<List<Gift>> gifts;
  final Option<List<Reservation>> reservations;

  PersonSources copyWith({
    Option<List<Person>>? people,
    Option<List<Gift>>? gifts,
    Option<List<Reservation>>? reservations,
  }) => PersonSources(
    people: people ?? this.people,
    gifts: gifts ?? this.gifts,
    reservations: reservations ?? this.reservations,
  );

  Option<PersonOverview> overview({
    required Person person,
    required String uid,
    required DateTime today,
  }) => people.flatMap(
    (people) => gifts.flatMap(
      (gifts) => reservations.map((reservations) {
        final isMe = person.id == uid;
        final names = {for (final p in people) p.id: p.displayName};
        final byGift = {for (final r in reservations) r.giftId: r};
        String nameOf(String id) =>
            Option.fromNullable(names[id]).getOrElse(() => '');
        return PersonOverview(
          person: person,
          isMe: isMe,
          daysLeft: person.birthday.map((b) => b.daysUntilNext(today)),
          gifts: gifts
              .where((g) => g.recipientId == person.id && !g.archived)
              .where((g) => !isMe || (g.isWish && g.authorId == uid))
              .map(
                (gift) => PersonGift(
                  gift: gift,
                  origin: gift.isWish
                      ? const OriginWish()
                      : gift.authorId == uid
                      ? const OriginMine()
                      : OriginOther(nameOf(gift.authorId)),
                  status: isMe
                      ? const GiftAvailable()
                      : Option.fromNullable(byGift[gift.id]).match(
                          () => const GiftAvailable(),
                          (r) => switch (r.status) {
                            ReservationReserved() =>
                              r.reservedBy == uid
                                  ? const GiftReservedByMe()
                                  : GiftReservedBy(nameOf(r.reservedBy)),
                            ReservationBought() || ReservationGiven() =>
                              GiftBought(byMe: r.reservedBy == uid),
                          },
                        ),
                ),
              )
              .toList(),
        );
      }),
    ),
  );
}
