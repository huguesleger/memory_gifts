import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_status.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/gift_detail_view.dart';
import 'package:memory_gifts/features/gift_given/presentation/model/given_gift.dart';

GivenGift givenFromDetail(GiftDetailView view) => GivenGift(
  recipientName: view.recipientName,
  title: view.gift.title,
  occasion: view.gift.occasion,
  imageUrl: view.gift.imageUrl,
  reservedAt: switch (view.status) {
    DetailReservedByMe(:final reservedAt) ||
    DetailBoughtByMe(:final reservedAt) => reservedAt,
    DetailAvailable() ||
    DetailReservedBy() ||
    DetailBoughtBy() ||
    DetailGiven() ||
    DetailHidden() => const None(),
  },
);
