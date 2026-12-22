import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_filter.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservations_sources.dart';

Person _person(String id, String name, Birthday birthday) => Person(
  id: id,
  kind: const AdultPerson(),
  displayName: name,
  photoUrl: const None(),
  birthday: Some(birthday),
  groupNames: const [],
);

Gift _gift(
  String id,
  String recipientId,
  GiftOccasion occasion, {
  bool archived = false,
}) => Gift(
  id: id,
  kind: const GiftIdea(),
  title: id,
  recipientId: recipientId,
  authorId: 'author',
  price: const None(),
  url: const None(),
  imageUrl: const None(),
  note: const None(),
  archived: archived,
  occasion: Some(occasion),
  readerIds: const ['me'],
  visibility: const GroupsVisibility([]),
);

Reservation _reservation(
  String giftId,
  ReservationStatus status, {
  String by = 'me',
}) => Reservation(
  giftId: giftId,
  status: status,
  reservedBy: by,
  reservedAt: const None(),
);

void main() {
  final today = DateTime(2026, 12, 21);
  final sources = ReservationsSources(
    people: Some([
      _person(
        'ludmila',
        'Ludmila',
        const Birthday(day: 22, month: 12, year: None()),
      ),
      _person('sacha', 'Sacha', const Birthday(day: 7, month: 5, year: None())),
    ]),
    gifts: Some([
      _gift('liseuse', 'ludmila', const BirthdayOccasion()),
      _gift('the', 'ludmila', const ChristmasOccasion()),
      _gift('quad', 'sacha', const BirthdayOccasion()),
      _gift('autre', 'sacha', const ChristmasOccasion()),
      _gift('offert', 'sacha', const ChristmasOccasion(), archived: true),
      _gift('archive', 'sacha', const ChristmasOccasion(), archived: true),
    ]),
    reservations: Some([
      _reservation('liseuse', const ReservationBought()),
      _reservation('the', const ReservationReserved()),
      _reservation('quad', const ReservationReserved()),
      _reservation('autre', const ReservationReserved(), by: 'papa'),
      _reservation('offert', const ReservationGiven()),
      _reservation('archive', const ReservationReserved()),
    ]),
  );
  final overview = sources.overview(uid: 'me', today: today).toNullable()!;

  test('lists my reservations by gift, soonest first', () {
    expect(overview.items.map((i) => (i.gift.id, i.daysLeft)), [
      ('liseuse', const Some(1)),
      ('offert', const Some(4)),
      ('the', const Some(4)),
      ('quad', const Some(137)),
    ]);
  });

  test('splits the tabs by status and keeps given gifts', () {
    List<String> ids(ReservationFilter filter) =>
        overview.visible(filter).map((i) => i.gift.id).toList();
    expect(ids(const ToBuyReservations()), ['the', 'quad']);
    expect(ids(const BoughtReservations()), ['liseuse']);
    expect(ids(const GivenReservations()), ['offert']);
  });

  test('a bought gift due tomorrow is waiting to be given', () {
    expect(overview.toGiveNow.map((i) => i.gift.id), ['liseuse']);
  });

  test('waits for every source before building the list', () {
    expect(
      const ReservationsSources().overview(uid: 'me', today: today),
      const None(),
    );
  });
}
