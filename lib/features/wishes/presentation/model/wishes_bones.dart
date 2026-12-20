import 'package:memory_gifts/core/widgets/skeleton/entity_bones.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';

final List<Gift> wishesBones = List.generate(
  3,
  (index) => boneGift(index, kind: const GiftWish()),
);
