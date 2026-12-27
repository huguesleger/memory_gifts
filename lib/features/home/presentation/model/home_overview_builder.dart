import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_deadline.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/home/presentation/model/christmas_progress.dart';
import 'package:memory_gifts/features/home/presentation/model/family_activity_builder.dart';
import 'package:memory_gifts/features/home/presentation/model/home_overview.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

const int _christmasWindowDays = 60;
const int _shownBirthdays = 6;

HomeOverview buildHomeOverview({
  required List<Person> people,
  required List<Gift> gifts,
  required List<Reservation> reservations,
  required String uid,
  required DateTime today,
}) {
  final active = gifts.where((gift) => !gift.archived).toList();
  final activeById = {for (final gift in active) gift.id: gift};
  final reservedIds = {
    for (final r in reservations)
      if (r.isActive) r.giftId,
  };
  final mine = reservations
      .where((r) => r.reservedBy == uid && r.isActive)
      .toList();
  final others = people.where((person) => person.id != uid).toList();

  Option<MyReservation> myReservationFor(Person person) => mine
      .expand(
        (r) => Option.fromNullable(activeById[r.giftId])
            .filter((gift) => gift.recipientId == person.id)
            .map(
              (gift) => MyReservation(
                status: r.status is ReservationReserved
                    ? const ToBuy()
                    : const Bought(),
              ),
            )
            .match(() => const <MyReservation>[], (m) => [m]),
      )
      .sortWith((m) => m.status is ToBuy ? 0 : 1, Order.orderInt)
      .firstOption;

  final sorted =
      others
          .expand(
            (person) => person.birthday
                .map((birthday) {
                  final ideas = active
                      .where((gift) => gift.recipientId == person.id)
                      .toList();
                  return UpcomingBirthday(
                    person: person,
                    daysLeft: birthday.daysUntilNext(today),
                    ideaCount: ideas.length,
                    availableIdeas: ideas
                        .where((gift) => !reservedIds.contains(gift.id))
                        .length,
                    myReservation: myReservationFor(person),
                  );
                })
                .match(() => const <UpcomingBirthday>[], (b) => [b]),
          )
          .toList()
        ..sort((a, b) => a.daysLeft.compareTo(b.daysLeft));
  final next = sorted.firstOption.filter(
    (birthday) => AppDeadline.of(birthday.daysLeft) is UrgentDeadline,
  );
  final rest = sorted.skip(next.isSome() ? 1 : 0).toList();
  final christmasDays = const Birthday(
    day: 25,
    month: 12,
    year: None(),
  ).daysUntilNext(today);

  return HomeOverview(
    next: next,
    upcoming: rest.take(_shownBirthdays).toList(),
    christmas: christmasDays <= _christmasWindowDays && others.isNotEmpty
        ? Some(
            ChristmasProgress(
              daysLeft: christmasDays,
              covered: others
                  .where(
                    (person) => reservations.any(
                      (r) => Option.fromNullable(activeById[r.giftId]).match(
                        () => false,
                        (gift) =>
                            gift.recipientId == person.id &&
                            gift.occasion.match(
                              () => false,
                              (o) => o is ChristmasOccasion,
                            ),
                      ),
                    ),
                  )
                  .length,
              total: others.length,
            ),
          )
        : const None(),
    withoutIdea: rest.where((b) => b.ideaCount == 0).firstOption,
    reservationCount: mine.length,
    toBuyCount: mine.where((r) => r.status is ReservationReserved).length,
    wishCount: active
        .where((gift) => gift.isWish && gift.recipientId == uid)
        .length,
    activity: buildFamilyActivity(
      people: people,
      gifts: active,
      reservations: reservations,
      uid: uid,
      now: today,
    ),
  );
}
