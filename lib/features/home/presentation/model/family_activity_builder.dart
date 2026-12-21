import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/home/presentation/model/family_activity.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

const int _recentDays = 30;
const int _shown = 3;

List<FamilyActivity> buildFamilyActivity({
  required List<Person> people,
  required List<Gift> gifts,
  required List<Reservation> reservations,
  required String uid,
  required DateTime now,
}) {
  final byId = {for (final person in people) person.id: person};
  final giftsById = {for (final gift in gifts) gift.id: gift};
  final since = now.subtract(const Duration(days: _recentDays));
  Option<Person> find(String id) => Option.fromNullable(byId[id]);
  bool isRecent(DateTime at) => at.isAfter(since);

  final reserved = <FamilyActivity>[
    for (final reservation in reservations)
      if (reservation.reservedBy != uid)
        ...Option.Do(($) {
              final at = $(reservation.reservedAt);
              final gift = $(
                Option.fromNullable(giftsById[reservation.giftId]),
              );
              return ReservedActivity(
                actor: $(find(reservation.reservedBy)),
                recipient: $(find(gift.recipientId)),
                at: at,
              );
            })
            .filter((activity) => isRecent(activity.at))
            .match(() => const <ReservedActivity>[], (a) => [a]),
  ];

  final added = <String, List<(Gift, DateTime)>>{};
  for (final gift in gifts.where((gift) => gift.authorId != uid)) {
    gift.createdAt
        .filter(isRecent)
        .map(
          (at) => added
              .putIfAbsent(
                '${gift.authorId}|${gift.recipientId}|${gift.isWish}|'
                '${at.year}-${at.month}-${at.day}',
                () => [],
              )
              .add((gift, at)),
        );
  }
  final additions = [
    for (final group in added.values)
      ...Option.Do(($) {
        final (gift, _) = group.first;
        final actor = $(find(gift.authorId));
        final at = group.map((entry) => entry.$2).reduce(_latest);
        final FamilyActivity activity =
            gift.isWish && gift.authorId == gift.recipientId
            ? WishesAddedActivity(actor: actor, at: at, count: group.length)
            : IdeasAddedActivity(
                actor: actor,
                at: at,
                recipient: $(find(gift.recipientId)),
                count: group.length,
              );
        return activity;
      }).match(() => const <FamilyActivity>[], (a) => [a]),
  ];

  return ([
    ...reserved,
    ...additions,
  ]..sort((a, b) => b.at.compareTo(a.at))).take(_shown).toList();
}

DateTime _latest(DateTime a, DateTime b) => a.isAfter(b) ? a : b;
