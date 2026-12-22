import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthdays_sources.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/people/domain/entities/circle.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

Person _person(String id, int day, int month) => Person(
  id: id,
  kind: const AdultPerson(),
  displayName: id,
  photoUrl: const None(),
  birthday: Some(Birthday(day: day, month: month, year: const None())),
  groupNames: const [],
);

Gift _gift(String id, String recipient, {bool christmas = false}) => Gift(
  id: id,
  kind: const GiftIdea(),
  title: id,
  recipientId: recipient,
  authorId: 'me',
  price: const None(),
  url: const None(),
  imageUrl: const None(),
  note: const None(),
  archived: false,
  occasion: christmas ? const Some(ChristmasOccasion()) : const None(),
  readerIds: const [],
  visibility: const GroupsVisibility([]),
);

Reservation _reservation(String giftId, String by) => Reservation(
  giftId: giftId,
  status: const ReservationReserved(),
  reservedBy: by,
  reservedAt: const None(),
);

void main() {
  final today = DateTime(2026, 12, 21);
  final circle = Circle(
    groups: const [],
    people: [
      _person('me', 1, 9),
      _person('ludmila', 22, 12),
      _person('sacha', 7, 5),
      _person('lina', 3, 12),
    ],
  );
  final entries = birthdayEntries(
    circle: circle,
    gifts: [
      _gift('g1', 'sacha'),
      _gift('g2', 'ludmila', christmas: true),
      _gift('g3', 'ludmila'),
    ],
    reservations: [_reservation('g1', 'me'), _reservation('g2', 'mamie')],
    uid: 'me',
    today: today,
  );

  test('entries are sorted by countdown, Noël included', () {
    expect(entries.map((e) => e.daysLeft), [1, 4, 137, 254, 347]);
    expect(entries[1], isA<ChristmasEntry>());
  });

  test('Noël counts people other than me with a Christmas reservation', () {
    final christmas = entries.whereType<ChristmasEntry>().single;
    expect((christmas.covered, christmas.total), (1, 3));
  });

  test('person entries know my reservations and free ideas', () {
    final byId = {
      for (final e in entries.whereType<PersonEntry>()) e.person.id: e,
    };
    expect(byId['sacha']!.reservedByMe, isTrue);
    expect(byId['ludmila']!.reservedByMe, isFalse);
    expect(byId['ludmila']!.available, 1);
    expect(byId['me']!.isMe, isTrue);
  });

  test('months start with the current one and count people only', () {
    final months = monthCounts(entries, today);
    expect(months.first, const MonthCount(month: 12, count: 2));
    expect(months[1].month, 1);
    expect(months.length, 12);
  });
}
