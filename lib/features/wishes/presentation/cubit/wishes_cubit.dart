import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/core/util/skeleton_loading.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';
import 'package:memory_gifts/features/wishes/presentation/cubit/wishes_state.dart';
import 'package:memory_gifts/features/wishes/presentation/model/wish_filter.dart';

class WishesCubit extends SafeCubit<WishesState> with SkeletonLoading {
  @override
  bool isSkeleton(WishesState state) => state is WishesLoading;

  WishesCubit({required String uid, required GiftRepository giftRepository})
    : _uid = uid,
      _giftRepository = giftRepository,
      super(const WishesLoading());

  final String _uid;
  final GiftRepository _giftRepository;
  Option<StreamSubscription<void>> _subscription = const None();

  void start() {
    holdSkeleton();
    _subscription = Some(
      _giftRepository.watchVisibleGifts(_uid).listen(_update),
    );
  }

  Future<Unit> retry() async {
    await _cancel();
    emit(const WishesLoading());
    start();
    return unit;
  }

  void select(WishFilter filter) => switch (state) {
    final WishesLoaded loaded => emit(loaded.copyWith(filter: filter)),
    WishesLoading() || WishesFailed() => null,
  };

  void _update(Either<Failure, List<Gift>> result) => emit(
    result.match(WishesFailed.new, (gifts) {
      final wishes = gifts
          .where(
            (gift) =>
                gift.isWish &&
                gift.recipientId == _uid &&
                gift.authorId == _uid &&
                !gift.archived,
          )
          .toList();
      return switch (state) {
        final WishesLoaded loaded => loaded.copyWith(wishes: wishes),
        WishesLoading() || WishesFailed() => WishesLoaded(wishes: wishes),
      };
    }),
  );

  Future<void> _cancel() =>
      _subscription.match(() => Future.value(), (s) => s.cancel());

  @override
  Future<void> close() async {
    await _cancel();
    return super.close();
  }
}
