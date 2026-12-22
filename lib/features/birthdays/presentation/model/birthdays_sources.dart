import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/people/domain/entities/circle.dart';

class BirthdaysSources {
  const BirthdaysSources({
    this.circle = const None(),
    this.gifts = const None(),
    this.reservations = const None(),
  });

  final Option<Circle> circle;
  final Option<List<Gift>> gifts;
  final Option<List<Reservation>> reservations;

  BirthdaysSources copyWith({
    Option<Circle>? circle,
    Option<List<Gift>>? gifts,
    Option<List<Reservation>>? reservations,
  }) => BirthdaysSources(
    circle: circle ?? this.circle,
    gifts: gifts ?? this.gifts,
    reservations: reservations ?? this.reservations,
  );

  Option<(Circle, List<Gift>, List<Reservation>)> get ready => circle.flatMap(
    (circle) => gifts.flatMap(
      (gifts) => reservations.map(
        (reservations) => (
          circle,
          gifts.where((gift) => !gift.archived).toList(),
          reservations.where((r) => r.isActive).toList(),
        ),
      ),
    ),
  );
}

DateTime _day(DateTime date) => DateTime.utc(date.year, date.month, date.day);

DateTime nextOccurrence(int month, int day, DateTime today) {
  final start = _day(today);
  final thisYear = DateTime.utc(today.year, month, day);
  return thisYear.isBefore(start)
      ? DateTime.utc(today.year + 1, month, day)
      : thisYear;
}

List<BirthdayEntry> birthdayEntries({
  required Circle circle,
  required List<Gift> gifts,
  required List<Reservation> reservations,
  required String uid,
  required DateTime today,
}) {
  final start = _day(today);
  final reservedIds = reservations.map((r) => r.giftId).toSet();
  final mineIds = {
    for (final r in reservations)
      if (r.reservedBy == uid) r.giftId,
  };
  final people = circle.people.where((p) => p.birthday.isSome()).toList();
  final others = circle.people.where((p) => p.id != uid);
  final christmas = nextOccurrence(12, 25, today);
  return [
    for (final person in people)
      ...person.birthday.match(() => const <PersonEntry>[], (birthday) {
        final date = nextOccurrence(birthday.month, birthday.day, today);
        final ideas = gifts.where((g) => g.recipientId == person.id).toList();
        return [
          PersonEntry(
            date: date,
            daysLeft: date.difference(start).inDays,
            person: person,
            isMe: person.id == uid,
            ideaCount: ideas.length,
            available: ideas.where((g) => !reservedIds.contains(g.id)).length,
            reservedByMe: ideas.any((g) => mineIds.contains(g.id)),
          ),
        ];
      }),
    ChristmasEntry(
      date: christmas,
      daysLeft: christmas.difference(start).inDays,
      covered: others
          .where(
            (person) => gifts.any(
              (g) =>
                  g.recipientId == person.id &&
                  reservedIds.contains(g.id) &&
                  g.occasion.match(() => false, (o) => o is ChristmasOccasion),
            ),
          )
          .length,
      total: others.length,
    ),
  ]..sort((a, b) => a.daysLeft.compareTo(b.daysLeft));
}

List<MonthCount> monthCounts(List<BirthdayEntry> entries, DateTime today) => [
  for (var offset = 0; offset < 12; offset++)
    MonthCount(
      month: (today.month - 1 + offset) % 12 + 1,
      count: entries
          .whereType<PersonEntry>()
          .where((e) => e.date.month == (today.month - 1 + offset) % 12 + 1)
          .length,
    ),
];
