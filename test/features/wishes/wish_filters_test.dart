import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/wishes/presentation/cubit/wishes_state.dart';
import 'package:memory_gifts/features/wishes/presentation/model/wish_filter.dart';

Gift _wish(String id, GiftOccasion occasion) => Gift(
  id: id,
  kind: const GiftWish(),
  title: id,
  recipientId: 'me',
  authorId: 'me',
  price: const None(),
  url: const None(),
  imageUrl: const None(),
  note: const None(),
  archived: false,
  occasion: Some(occasion),
  readerIds: const ['me'],
  visibility: const GroupsVisibility([]),
);

void main() {
  final christmas = _wish('a', const ChristmasOccasion());
  final birthday = _wish('b', const BirthdayOccasion());

  test('filters show once two categories have wishes', () {
    final state = WishesLoaded(
      wishes: [christmas, birthday],
      filter: const BirthdayWishes(),
    );
    expect(state.showFilters, isTrue);
    expect(state.visible, [birthday]);
  });

  test('a hidden filter row never hides wishes', () {
    final state = WishesLoaded(
      wishes: [christmas],
      filter: const BirthdayWishes(),
    );
    expect(state.showFilters, isFalse);
    expect(state.visible, [christmas]);
  });
}
