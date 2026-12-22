import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_status.dart';

class GiftDetailView extends Equatable {
  const GiftDetailView({
    required this.gift,
    required this.status,
    required this.isAuthor,
    required this.authorName,
    required this.recipientName,
    required this.occasionDate,
    this.recipientPhoto = const None(),
    required this.groupNames,
  });

  final Gift gift;
  final DetailStatus status;
  final bool isAuthor;
  final String authorName;
  final String recipientName;
  final Option<DateTime> occasionDate;
  final Option<String> recipientPhoto;
  final List<String> groupNames;

  bool get canEdit =>
      isAuthor &&
      switch (status) {
        DetailBoughtByMe() || DetailBoughtBy() || DetailGiven() => false,
        DetailAvailable() ||
        DetailReservedByMe() ||
        DetailReservedBy() ||
        DetailHidden() => true,
      };

  @override
  List<Object?> get props => [
    gift,
    status.runtimeType,
    isAuthor,
    authorName,
    recipientName,
    occasionDate,
    recipientPhoto,
    groupNames,
  ];
}
