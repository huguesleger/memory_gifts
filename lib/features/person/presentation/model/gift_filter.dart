import 'package:memory_gifts/features/person/presentation/model/person_gift.dart';

sealed class GiftFilter {
  const GiftFilter();

  bool accepts(GiftStatus status) => switch (this) {
    AvailableFilter() => status is GiftAvailable,
    ReservedFilter() => status is GiftReservedByMe || status is GiftReservedBy,
    BoughtFilter() => status is GiftBought,
  };
}

final class AvailableFilter extends GiftFilter {
  const AvailableFilter();
}

final class ReservedFilter extends GiftFilter {
  const ReservedFilter();
}

final class BoughtFilter extends GiftFilter {
  const BoughtFilter();
}
