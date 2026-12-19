import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/home/presentation/model/home_overview.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

class HomeSources {
  const HomeSources({
    this.people = const None(),
    this.gifts = const None(),
    this.reservations = const None(),
  });

  final Option<List<Person>> people;
  final Option<List<Gift>> gifts;
  final Option<List<Reservation>> reservations;

  HomeSources copyWith({
    Option<List<Person>>? people,
    Option<List<Gift>>? gifts,
    Option<List<Reservation>>? reservations,
  }) => HomeSources(
    people: people ?? this.people,
    gifts: gifts ?? this.gifts,
    reservations: reservations ?? this.reservations,
  );

  Option<HomeOverview> overview({
    required String uid,
    required DateTime today,
  }) => people.flatMap(
    (people) => gifts.flatMap(
      (gifts) => reservations.map(
        (reservations) => _overview(people, gifts, reservations, uid, today),
      ),
    ),
  );

  static HomeOverview _overview(
    List<Person> people,
    List<Gift> gifts,
    List<Reservation> reservations,
    String uid,
    DateTime today,
  ) {
    final reservedIds = reservations.map((r) => r.giftId).toSet();
    final active = gifts.where((gift) => !gift.archived);
    int available(Person person) => active
        .where((g) => g.recipientId == person.id && !reservedIds.contains(g.id))
        .length;
    return HomeOverview(
      upcoming:
          people
              .expand<UpcomingBirthday>(
                (person) => person.birthday
                    .map(
                      (birthday) => UpcomingBirthday(
                        person: person,
                        daysLeft: _daysUntil(birthday, today),
                        isMe: person.id == uid,
                        availableIdeas: person.id == uid
                            ? const None()
                            : Some(available(person)),
                      ),
                    )
                    .match(() => const [], (upcoming) => [upcoming]),
              )
              .toList()
            ..sort((a, b) => a.daysLeft.compareTo(b.daysLeft)),
      reservationCount: reservations
          .where((r) => r.reservedBy == uid && r.isActive)
          .length,
      wishCount: active
          .where((g) => g.kind is GiftWish && g.recipientId == uid)
          .length,
    );
  }

  static int _daysUntil(Birthday birthday, DateTime today) {
    final start = DateTime.utc(today.year, today.month, today.day);
    final thisYear = DateTime.utc(today.year, birthday.month, birthday.day);
    return (thisYear.isBefore(start)
            ? DateTime.utc(today.year + 1, birthday.month, birthday.day)
            : thisYear)
        .difference(start)
        .inDays;
  }
}
