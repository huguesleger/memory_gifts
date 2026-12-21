import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

sealed class GiftKind {
  const GiftKind();
}

final class GiftIdea extends GiftKind {
  const GiftIdea();
}

final class GiftWish extends GiftKind {
  const GiftWish();
}

sealed class GiftOccasion {
  const GiftOccasion();
}

final class BirthdayOccasion extends GiftOccasion {
  const BirthdayOccasion();
}

final class ChristmasOccasion extends GiftOccasion {
  const ChristmasOccasion();
}

final class OtherOccasion extends GiftOccasion {
  const OtherOccasion();
}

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

class Gift extends Equatable {
  const Gift({
    required this.id,
    required this.kind,
    required this.title,
    required this.recipientId,
    required this.authorId,
    required this.price,
    required this.url,
    required this.imageUrl,
    required this.note,
    required this.archived,
    required this.occasion,
    required this.readerIds,
    required this.visibility,
    this.createdAt = const None(),
  });

  final String id;
  final GiftKind kind;
  final String title;
  final String recipientId;
  final String authorId;
  final Option<double> price;
  final Option<String> url;
  final Option<String> imageUrl;
  final Option<String> note;
  final bool archived;
  final Option<GiftOccasion> occasion;
  final List<String> readerIds;
  final GiftVisibility visibility;
  final Option<DateTime> createdAt;

  bool get isWish => kind is GiftWish;

  @override
  List<Object?> get props => [
    id,
    kind,
    title,
    recipientId,
    authorId,
    price,
    url,
    imageUrl,
    note,
    archived,
    occasion,
    readerIds,
    visibility,
    createdAt,
  ];
}
