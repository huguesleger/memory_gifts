import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';

class GivenGift extends Equatable {
  const GivenGift({
    required this.recipientName,
    required this.title,
    required this.occasion,
    required this.reservedAt,
    required this.imageUrl,
  });

  final String recipientName;
  final String title;
  final Option<GiftOccasion> occasion;
  final Option<DateTime> reservedAt;
  final Option<String> imageUrl;

  @override
  List<Object?> get props => [
    recipientName,
    title,
    occasion,
    reservedAt,
    imageUrl,
  ];
}
