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

Gift _gift(String id, String recipientId, GiftOccasion occasion) => Gift(
  id: id,
  kind: const GiftIdea(),
  title: id,
  recipientId: recipientId,
  authorId: 'author',
  price: const None(),
  url: const None(),
  imageUrl: const None(),
  note: const None(),
  archived: false,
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
  final today = DateTime(2026, 12, 10);
  final sources = ReservationsSources(
    people: Some([
      _person(
        'ludmila',
        'Ludmila',
        const Birthday(day: 22, month: 12, year: None()),
      ),
      _person('sacha', 'Sacha', const Birthday(day: 3, month: 5, year: None())),
    ]),
    gifts: Some([
      _gift('liseuse', 'ludmila', const BirthdayOccasion()),
      _gift('atelier', 'ludmila', const BirthdayOccasion()),
      _gift('lego', 'sacha', const ChristmasOccasion()),
      _gift('livre', 'sacha', const ChristmasOccasion()),
      _gift('autre', 'sacha', const ChristmasOccasion()),
      _gift('offert', 'sacha', const ChristmasOccasion()),
    ]),
    reservations: Some([
      _reservation('atelier', const ReservationBought()),
      _reservation('liseuse', const ReservationReserved()),
      _reservation('lego', const ReservationReserved()),
      _reservation('livre', const ReservationReserved()),
      _reservation('autre', const ReservationReserved(), by: 'papa'),
      _reservation('offert', const ReservationGiven()),
    ]),
  );

  test(
    'groups my active reservations by person and occasion, soonest first',
    () {
      final overview = sources.overview(uid: 'me', today: today).toNullable()!;
      expect(
        overview.groups.map((g) => (g.recipient.toNullable()!.id, g.daysLeft)),
        [('ludmila', const Some(12)), ('sacha', const Some(15))],
      );
      expect(overview.groups.first.items.map((i) => i.gift.id), [
        'liseuse',
        'atelier',
      ]);
      expect(overview.count(const AllReservations()), 4);
      expect(overview.count(const ToBuyReservations()), 3);
      expect(overview.count(const BoughtReservations()), 1);
    },
  );

  test('the bought filter keeps only groups with a bought gift', () {
    final overview = sources.overview(uid: 'me', today: today).toNullable()!;
    final bought = overview.visible(const BoughtReservations());
    expect(bought.map((g) => g.items.map((i) => i.gift.id).toList()), [
      ['atelier'],
    ]);
  });

  test('waits for every source before building the list', () {
    expect(
      const ReservationsSources().overview(uid: 'me', today: today),
      const None(),
    );
  });
}
