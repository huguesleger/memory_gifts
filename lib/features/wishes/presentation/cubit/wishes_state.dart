import 'package:equatable/equatable.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/wishes/presentation/model/wish_filter.dart';

sealed class WishesState extends Equatable {
  const WishesState();

  @override
  List<Object?> get props => const [];
}

final class WishesLoading extends WishesState {
  const WishesLoading();
}

final class WishesLoaded extends WishesState {
  const WishesLoaded({required this.wishes, this.filter = const AllWishes()});

  final List<Gift> wishes;
  final WishFilter filter;

  List<Gift> get visible => wishes.where(filter.accepts).toList();

  WishesLoaded copyWith({List<Gift>? wishes, WishFilter? filter}) =>
      WishesLoaded(
        wishes: wishes ?? this.wishes,
        filter: filter ?? this.filter,
      );

  @override
  List<Object?> get props => [wishes, filter];
}

final class WishesFailed extends WishesState {
  const WishesFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
