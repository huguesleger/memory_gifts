import 'package:equatable/equatable.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/gift_given/presentation/model/given_gift.dart';

sealed class ReservationFeedback extends Equatable {
  const ReservationFeedback(this.giftId);

  final String giftId;

  @override
  List<Object?> get props => [runtimeType, giftId];
}

final class MarkedBought extends ReservationFeedback {
  const MarkedBought(super.giftId);
}

final class MarkedGiven extends ReservationFeedback {
  const MarkedGiven(super.giftId, this.given);

  final GivenGift given;

  @override
  List<Object?> get props => [...super.props, given];
}

final class ActionFailed extends ReservationFeedback {
  const ActionFailed(super.giftId, this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [...super.props, failure];
}
