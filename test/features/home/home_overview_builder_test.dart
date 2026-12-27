import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/home/presentation/model/family_activity.dart';
import 'package:memory_gifts/features/home/presentation/model/home_overview_builder.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

Person person(String id, int day, int month) => Person(
  id: id,
  kind: const AdultPerson(),
  displayName: id,
  photoUrl: const None(),
  birthday: Some(Birthday(day: day, month: month, year: const None())),
  groupNames: const [],
);

Gift gift(String id, {required String to, required String by, DateTime? at}) =>
    Gift(
      id: id,
      kind: to == by ? const GiftWish() : const GiftIdea(),
      title: id,
      recipientId: to,
      authorId: by,
      price: const None(),
      url: const None(),
      imageUrl: const None(),
      note: const None(),
      archived: false,
      occasion: const None(),
      readerIds: const [],
      visibility: const GroupsVisibility([]),
      createdAt: Option.fromNullable(at),
    );

void main() {
  LocaleSettings.setLocale(AppLocale.fr);
  final today = DateTime(2026, 12, 21, 12);
  final people = [
    person('me', 22, 12),
    person('ludmila', 23, 12),
    person('sacha', 7, 5),
    person('mamie', 3, 2),
  ];

  test('the list skips me and the person of the top card', () {
    final overview = buildHomeOverview(
      people: people,
      gifts: const [],
      reservations: const [],
      uid: 'me',
      today: today,
    );
    expect(overview.next.map((b) => b.person.id), const Some('ludmila'));
    expect(overview.upcoming.map((b) => b.person.id), ['mamie', 'sacha']);
    expect(overview.withoutIdea.map((b) => b.person.id), const Some('mamie'));
  });

  test('family activity groups additions and shows reservations', () {
    final overview = buildHomeOverview(
      people: people,
      gifts: [
        gift('w1', to: 'ludmila', by: 'ludmila', at: today),
        gift('w2', to: 'ludmila', by: 'ludmila', at: today),
        gift('i1', to: 'sacha', by: 'me', at: today),
      ],
      reservations: [
        Reservation(
          giftId: 'w1',
          status: const ReservationReserved(),
          reservedBy: 'mamie',
          reservedAt: Some(today.subtract(const Duration(hours: 2))),
        ),
      ],
      uid: 'me',
      today: today,
    );
    expect(overview.activity, hasLength(2));
    expect(
      overview.activity.first,
      isA<WishesAddedActivity>().having((a) => a.count, 'count', 2),
    );
    expect(overview.activity.last, isA<ReservedActivity>());
  });

  test('the top card shows the next birthday even when it is far', () {
    final overview = buildHomeOverview(
      people: [person('mamie', 3, 7), person('sacha', 7, 5)],
      gifts: const [],
      reservations: const [],
      uid: 'me',
      today: DateTime(2026, 12, 27),
    );
    expect(overview.next.map((b) => b.person.id), const Some('sacha'));
    expect(overview.upcoming.map((b) => b.person.id), ['mamie']);
  });

  test('the no idea tile only comes along the Christmas tile', () {
    final overview = buildHomeOverview(
      people: people,
      gifts: const [],
      reservations: const [],
      uid: 'me',
      today: DateTime(2026, 12, 27),
    );
    expect(overview.christmas, const None());
    expect(overview.withoutIdea, const None());
  });

  test('the list stops at six birthdays', () {
    final overview = buildHomeOverview(
      people: [for (var i = 1; i <= 8; i++) person('p$i', i, 5)],
      gifts: const [],
      reservations: const [],
      uid: 'me',
      today: today,
    );
    expect(overview.upcoming, hasLength(6));
  });
}
