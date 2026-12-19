import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

sealed class GiftVisibility {
  const GiftVisibility();
}

final class GroupsVisibility extends GiftVisibility {
  const GroupsVisibility(this.groupIds);

  final List<String> groupIds;
}

final class PrivateVisibility extends GiftVisibility {
  const PrivateVisibility(this.invitedIds);

  final List<String> invitedIds;
}

class GiftDraft {
  const GiftDraft({
    required this.recipientId,
    required this.recipientKind,
    required this.title,
    required this.url,
    required this.price,
    required this.note,
    required this.occasion,
    required this.visibility,
    required this.photo,
  });

  final String recipientId;
  final PersonKind recipientKind;
  final String title;
  final Option<String> url;
  final Option<double> price;
  final Option<String> note;
  final Option<GiftOccasion> occasion;
  final GiftVisibility visibility;
  final Option<Uint8List> photo;
}
