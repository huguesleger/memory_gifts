import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/wishes/presentation/model/wish_filter.dart';

String occasionName(GiftOccasion occasion) => switch (occasion) {
  BirthdayOccasion() => t.wishes.birthday,
  ChristmasOccasion() => t.wishes.christmas,
  OtherOccasion() => t.wishes.other,
};

String filterLabel(WishFilter filter, int total) => switch (filter) {
  AllWishes() => t.wishes.all(n: total),
  BirthdayWishes() => t.wishes.birthday,
  ChristmasWishes() => t.wishes.christmas,
  OtherWishes() => t.wishes.other,
};
