import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';

class MemberCounts {
  const MemberCounts({
    required this.wishes,
    required this.ideas,
    required this.reserved,
  });

  factory MemberCounts.of({
    required String memberId,
    required List<Gift> gifts,
    required List<Reservation> reservations,
  }) {
    final reservedIds = {
      for (final reservation in reservations)
        if (reservation.isActive) reservation.giftId,
    };
    final active = gifts
        .where((gift) => !gift.archived && gift.recipientId == memberId)
        .toList();
    return MemberCounts(
      wishes: active.where((gift) => gift.kind is GiftWish).length,
      ideas: active.length,
      reserved: active.where((gift) => reservedIds.contains(gift.id)).length,
    );
  }

  final int wishes;
  final int ideas;
  final int reserved;
}
