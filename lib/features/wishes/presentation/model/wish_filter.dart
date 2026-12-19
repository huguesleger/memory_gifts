import 'package:memory_gifts/features/gift/domain/entities/gift.dart';

sealed class WishFilter {
  const WishFilter();

  bool accepts(Gift gift) => switch (this) {
    AllWishes() => true,
    BirthdayWishes() => gift.occasion.match(
      () => false,
      (o) => o is BirthdayOccasion,
    ),
    ChristmasWishes() => gift.occasion.match(
      () => false,
      (o) => o is ChristmasOccasion,
    ),
    OtherWishes() => gift.occasion.match(
      () => true,
      (occasion) => occasion is OtherOccasion,
    ),
  };
}

final class AllWishes extends WishFilter {
  const AllWishes();
}

final class BirthdayWishes extends WishFilter {
  const BirthdayWishes();
}

final class ChristmasWishes extends WishFilter {
  const ChristmasWishes();
}

final class OtherWishes extends WishFilter {
  const OtherWishes();
}
