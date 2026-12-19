import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_status.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/gift_detail_view.dart';
import 'package:memory_gifts/features/people/domain/entities/circle.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class GiftDetailSources {
  const GiftDetailSources({
    this.gifts = const None(),
    this.reservations = const None(),
    this.circle = const None(),
  });

  final Option<List<Gift>> gifts;
  final Option<List<Reservation>> reservations;
  final Option<Circle> circle;

  GiftDetailSources copyWith({
    Option<List<Gift>>? gifts,
    Option<List<Reservation>>? reservations,
    Option<Circle>? circle,
  }) => GiftDetailSources(
    gifts: gifts ?? this.gifts,
    reservations: reservations ?? this.reservations,
    circle: circle ?? this.circle,
  );

  Option<Option<GiftDetailView>> view({
    required String giftId,
    required String uid,
    required DateTime today,
  }) => Option.Do(($) {
    final gifts = $(this.gifts);
    final reservations = $(this.reservations);
    final circle = $(this.circle);
    return Option.fromNullable(
      gifts.where((gift) => gift.id == giftId).firstOrNull,
    ).map((gift) {
      Option<Person> person(String id) => Option.fromNullable(
        circle.people.where((p) => p.id == id).firstOrNull,
      );
      String name(String id) => person(id)
          .map((p) => p.displayName.trim().split(' ').first)
          .getOrElse(() => t.giftDetail.someone);
      final reservation = Option.fromNullable(
        reservations.where((r) => r.giftId == giftId).firstOrNull,
      );
      return GiftDetailView(
        gift: gift,
        status: gift.recipientId == uid
            ? const DetailHidden()
            : reservation.match(
                () => const DetailAvailable(),
                (r) => switch (r.status) {
                  ReservationReserved() =>
                    r.reservedBy == uid
                        ? DetailReservedByMe(r.reservedAt)
                        : DetailReservedBy(name(r.reservedBy)),
                  ReservationBought() =>
                    r.reservedBy == uid
                        ? const DetailBoughtByMe()
                        : DetailBoughtBy(name(r.reservedBy)),
                  ReservationGiven() => const DetailGiven(),
                },
              ),
        isAuthor: gift.authorId == uid,
        authorName: name(gift.authorId),
        recipientName: name(gift.recipientId),
        occasionDate: gift.occasion.flatMap(
          (occasion) => switch (occasion) {
            BirthdayOccasion() =>
              person(gift.recipientId)
                  .flatMap((p) => p.birthday)
                  .map(
                    (b) =>
                        _day(today).add(Duration(days: b.daysUntilNext(today))),
                  ),
            ChristmasOccasion() => Some(_christmas(today)),
            OtherOccasion() => const None(),
          },
        ),
        groupNames: switch (gift.visibility) {
          GroupsVisibility(:final groupIds) =>
            circle.groups
                .where((group) => groupIds.contains(group.id))
                .map((group) => group.name)
                .toList(),
          PrivateVisibility() => const [],
        },
      );
    });
  });
}

DateTime _day(DateTime date) => DateTime.utc(date.year, date.month, date.day);

DateTime _christmas(DateTime today) {
  final thisYear = DateTime.utc(today.year, 12, 25);
  return thisYear.isBefore(_day(today))
      ? DateTime.utc(today.year + 1, 12, 25)
      : thisYear;
}
