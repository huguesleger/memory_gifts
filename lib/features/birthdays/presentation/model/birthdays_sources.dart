import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/group_filter.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/people/domain/entities/circle.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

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

  Option<(Circle, List<Gift>, Set<String>)> get ready => circle.flatMap(
    (circle) => gifts.flatMap(
      (gifts) => reservations.map(
        (reservations) => (
          circle,
          gifts.where((gift) => !gift.archived).toList(),
          reservations.where((r) => r.isActive).map((r) => r.giftId).toSet(),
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

bool _inGroup(Gift gift, GroupFilter filter) => switch (filter) {
  AllGroups() => true,
  OneGroup(:final groupId) => switch (gift.visibility) {
    GroupsVisibility(:final groupIds) => groupIds.contains(groupId),
    PrivateVisibility() => false,
  },
};

List<Person> peopleIn(Circle circle, GroupFilter filter) => circle.people
    .where((person) => person.birthday.isSome())
    .where(
      (person) => switch (filter) {
        AllGroups() => true,
        OneGroup(:final groupId) =>
          circle.groupsOf(person.id).any((group) => group.id == groupId),
      },
    )
    .toList();

List<MonthSection> monthSections({
  required Circle circle,
  required List<Gift> gifts,
  required Set<String> reservedIds,
  required GroupFilter filter,
  required String uid,
  required DateTime today,
}) {
  final start = _day(today);
  final people = peopleIn(circle, filter).expand<BirthdayEntry>(
    (person) => person.birthday
        .map((birthday) {
          final date = nextOccurrence(birthday.month, birthday.day, today);
          final mine = gifts.where((g) => g.recipientId == person.id);
          return PersonEntry(
            date: date,
            daysLeft: date.difference(start).inDays,
            person: person,
            isMe: person.id == uid,
            age: birthday.year.map((year) => date.year - year),
            available: mine.where((g) => !reservedIds.contains(g.id)).length,
            reserved: mine.where((g) => reservedIds.contains(g.id)).length,
            wishes: mine.where((g) => g.isWish).length,
          );
        })
        .match(() => const [], (entry) => [entry]),
  );
  final christmas = nextOccurrence(12, 25, today);
  final entries = [
    ...people,
    ChristmasEntry(
      date: christmas,
      daysLeft: christmas.difference(start).inDays,
      available: gifts
          .where((g) => g.recipientId != uid && !reservedIds.contains(g.id))
          .where((g) => _inGroup(g, filter))
          .length,
    ),
  ]..sort((a, b) => a.daysLeft.compareTo(b.daysLeft));
  return entries
      .fold<List<MonthSection>>(
        const [],
        (sections, entry) =>
            sections.isNotEmpty && sections.last.month == entry.date.month
            ? [
                ...sections.take(sections.length - 1),
                MonthSection(
                  month: entry.date.month,
                  entries: [...sections.last.entries, entry],
                ),
              ]
            : [
                ...sections,
                MonthSection(month: entry.date.month, entries: [entry]),
              ],
      )
      .toList();
}
