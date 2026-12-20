import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/widgets/skeleton/entity_bones.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_status.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/gift_detail_view.dart';

final GiftDetailView giftDetailBones = GiftDetailView(
  gift: boneGift(0),
  status: const DetailAvailable(),
  isAuthor: false,
  authorName: 'Prénom',
  recipientName: 'Prénom',
  occasionDate: Some(DateTime(2027, 9, 12)),
  groupNames: const ['Famille'],
);
