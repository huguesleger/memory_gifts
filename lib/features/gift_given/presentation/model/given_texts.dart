import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';
import 'package:memory_gifts/features/gift_given/presentation/model/given_gift.dart';

String givenChip(GivenGift given) => given.occasion.match(
  () => t.giftGiven.otherChip(name: given.recipientName),
  (occasion) => switch (occasion) {
    BirthdayOccasion() => t.giftGiven.birthdayChip(name: given.recipientName),
    ChristmasOccasion() => t.giftGiven.christmasChip(name: given.recipientName),
    OtherOccasion() => t.giftGiven.otherChip(name: given.recipientName),
  },
);

String givenMessage(GivenGift given) => given.occasion.match(
  () => t.giftGiven.otherMessage(name: given.recipientName, gift: given.title),
  (occasion) => switch (occasion) {
    BirthdayOccasion() => t.giftGiven.birthdayMessage(
      name: given.recipientName,
      gift: given.title,
    ),
    ChristmasOccasion() => t.giftGiven.christmasMessage(
      name: given.recipientName,
      gift: given.title,
    ),
    OtherOccasion() => t.giftGiven.otherMessage(
      name: given.recipientName,
      gift: given.title,
    ),
  },
);

String givenTimeline(GivenGift given) => given.reservedAt.match(
  () => t.giftGiven.givenToday,
  (date) => t.giftGiven.reservedThenGiven(date: longDate(date)),
);
