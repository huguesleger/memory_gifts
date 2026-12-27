import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_deadline.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';
import 'package:memory_gifts/features/gift_given/presentation/model/given_gift.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';

String recipientName(ReservedItem item) => item.recipient.match(
  () => t.reservations.someone,
  (person) => person.displayName.trim().split(' ').first,
);

String forLabel(ReservedItem item) =>
    t.reservations.forName(name: recipientName(item));

AppDeadline deadlineOf(ReservedItem item) =>
    item.daysLeft.match(() => const DistantDeadline(), AppDeadline.of);

String _occasionName(GiftOccasion occasion) => switch (occasion) {
  BirthdayOccasion() => t.reservations.birthday,
  ChristmasOccasion() => t.reservations.christmas,
  OtherOccasion() => t.reservations.other,
};

Option<String> occasionChip(ReservedItem item) => Option.Do(($) {
  final occasion = _occasionName($(item.gift.occasion));
  final date = $(item.date);
  final days = $(item.daysLeft);
  return switch (days) {
    0 => t.reservations.chipToday(occasion: occasion),
    1 => t.reservations.chipTomorrow(occasion: occasion),
    _ when AppDeadline.of(days) is UrgentDeadline => t.reservations.chipDays(
      occasion: occasion,
      n: days,
    ),
    _ => t.reservations.chipDate(date: longDate(date)),
  };
});

String bannerTitle(ReservedItem item) => item.gift.occasion.match(
  () => t.reservations.bannerOther(name: recipientName(item)),
  (occasion) => switch (occasion) {
    BirthdayOccasion() => t.reservations.bannerBirthday(
      name: recipientName(item),
    ),
    ChristmasOccasion() => t.reservations.bannerChristmas(
      name: recipientName(item),
    ),
    OtherOccasion() => t.reservations.bannerOther(name: recipientName(item)),
  },
);

String bannerSubtitle(ReservedItem item) => item.daysLeft.match(
  () => t.reservations.bannerToday(gift: item.gift.title),
  (days) => days == 0
      ? t.reservations.bannerToday(gift: item.gift.title)
      : t.reservations.bannerTomorrow(gift: item.gift.title),
);

GivenGift givenFromItem(ReservedItem item) => GivenGift(
  recipientName: recipientName(item),
  title: item.gift.title,
  occasion: item.gift.occasion,
  reservedAt: item.reservedAt,
  imageUrl: item.gift.imageUrl,
);
