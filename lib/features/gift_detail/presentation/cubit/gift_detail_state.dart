import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/gift_detail_view.dart';

sealed class GiftDetailState extends Equatable {
  const GiftDetailState();

  @override
  List<Object?> get props => const [];
}

final class GiftDetailLoading extends GiftDetailState {
  const GiftDetailLoading();
}

final class GiftDetailLoaded extends GiftDetailState {
  const GiftDetailLoaded({
    required this.view,
    this.isPending = false,
    this.isDeleting = false,
    this.actionFailure = const None(),
  });

  final GiftDetailView view;
  final bool isPending;
  final bool isDeleting;
  final Option<Failure> actionFailure;

  GiftDetailLoaded copyWith({
    GiftDetailView? view,
    bool? isPending,
    bool? isDeleting,
    Option<Failure>? actionFailure,
  }) => GiftDetailLoaded(
    view: view ?? this.view,
    isPending: isPending ?? this.isPending,
    isDeleting: isDeleting ?? this.isDeleting,
    actionFailure: actionFailure ?? this.actionFailure,
  );

  @override
  List<Object?> get props => [view, isPending, isDeleting, actionFailure];
}

final class GiftDetailGone extends GiftDetailState {
  const GiftDetailGone({required this.deletedByMe});

  final bool deletedByMe;

  @override
  List<Object?> get props => [deletedByMe];
}

final class GiftDetailFailed extends GiftDetailState {
  const GiftDetailFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
