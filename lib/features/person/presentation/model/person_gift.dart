import 'package:equatable/equatable.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';

sealed class GiftStatus {
  const GiftStatus();
}

final class GiftAvailable extends GiftStatus {
  const GiftAvailable();
}

final class GiftReservedByMe extends GiftStatus {
  const GiftReservedByMe();
}

final class GiftReservedBy extends GiftStatus {
  const GiftReservedBy(this.name);

  final String name;
}

final class GiftBought extends GiftStatus {
  const GiftBought({required this.byMe});

  final bool byMe;
}

sealed class GiftOrigin {
  const GiftOrigin();
}

final class OriginWish extends GiftOrigin {
  const OriginWish();
}

final class OriginMine extends GiftOrigin {
  const OriginMine();
}

final class OriginOther extends GiftOrigin {
  const OriginOther(this.name);

  final String name;
}

class PersonGift extends Equatable {
  const PersonGift({
    required this.gift,
    required this.status,
    required this.origin,
  });

  final Gift gift;
  final GiftStatus status;
  final GiftOrigin origin;

  @override
  List<Object?> get props => [gift, status.runtimeType, origin.runtimeType];
}
