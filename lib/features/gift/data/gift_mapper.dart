import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';

Option<T> _read<T>(Map<String, dynamic> json, String key) =>
    switch (json[key]) {
      final T value => Some(value),
      _ => const None(),
    };

Gift giftFromJson(String id, Map<String, dynamic> json) => Gift(
  id: id,
  kind: _read<String>(json, 'kind').getOrElse(() => 'idea') == 'wish'
      ? const GiftWish()
      : const GiftIdea(),
  title: _read<String>(json, 'title').getOrElse(() => ''),
  recipientId: _read<Map<String, dynamic>>(
    json,
    'recipient',
  ).flatMap((recipient) => _read<String>(recipient, 'id')).getOrElse(() => ''),
  authorId: _read<String>(json, 'authorId').getOrElse(() => ''),
  price: _read<num>(json, 'price').map((price) => price.toDouble()),
  url: _read<String>(json, 'url'),
  imageUrl: _read<String>(json, 'imageUrl'),
  note: _read<String>(json, 'note'),
  archived: _read<bool>(json, 'archived').getOrElse(() => false),
  occasion: _read<String>(json, 'occasion').flatMap(
    (occasion) => switch (occasion) {
      'birthday' => const Some(BirthdayOccasion()),
      'christmas' => const Some(ChristmasOccasion()),
      'other' => const Some(OtherOccasion()),
      _ => const None(),
    },
  ),
  readerIds: _strings(json, 'readerIds'),
  visibility: _read<String>(json, 'visibility').getOrElse(() => '') == 'private'
      ? PrivateVisibility(_strings(json, 'invitedIds'))
      : GroupsVisibility(_strings(json, 'groupIds')),
  createdAt: _read<Timestamp>(json, 'createdAt').map((t) => t.toDate()),
);

List<String> _strings(Map<String, dynamic> json, String key) =>
    _read<List<dynamic>>(
      json,
      key,
    ).map((ids) => ids.whereType<String>().toList()).getOrElse(() => const []);

Reservation reservationFromJson(String giftId, Map<String, dynamic> json) =>
    Reservation(
      giftId: giftId,
      status: switch (_read<String>(json, 'status').getOrElse(() => '')) {
        'bought' => const ReservationBought(),
        'given' => const ReservationGiven(),
        _ => const ReservationReserved(),
      },
      reservedBy: _read<String>(json, 'reservedBy').getOrElse(() => ''),
      reservedAt: _read<Timestamp>(json, 'reservedAt').map((t) => t.toDate()),
    );
