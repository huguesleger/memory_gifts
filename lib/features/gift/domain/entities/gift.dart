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
  ];
}
