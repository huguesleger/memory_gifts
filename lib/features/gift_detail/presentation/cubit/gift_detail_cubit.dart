import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/core/util/skeleton_loading.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';
import 'package:memory_gifts/features/gift_detail/presentation/cubit/gift_detail_state.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/gift_detail_sources.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/given_from_detail.dart';
import 'package:memory_gifts/features/gift_given/presentation/model/given_gift.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';

class GiftDetailCubit extends SafeCubit<GiftDetailState> with SkeletonLoading {
  @override
  bool isSkeleton(GiftDetailState state) => state is GiftDetailLoading;

  GiftDetailCubit({
    required String giftId,
    required String uid,
    required List<String> groupIds,
    required PeopleRepository peopleRepository,
    required GiftRepository giftRepository,
  }) : _giftId = giftId,
       _uid = uid,
       _groupIds = groupIds,
       _peopleRepository = peopleRepository,
       _giftRepository = giftRepository,
       super(const GiftDetailLoading());

  final String _giftId;
  final String _uid;
  final List<String> _groupIds;
  final PeopleRepository _peopleRepository;
  final GiftRepository _giftRepository;
  GiftDetailSources _sources = const GiftDetailSources();
  bool _deleting = false;
  List<StreamSubscription<void>> _subscriptions = const [];

  void start() {
    holdSkeleton();
    _subscriptions = [
      _giftRepository
          .watchVisibleGifts(_uid)
          .listen(
            (r) => _update(r.map((g) => _sources.copyWith(gifts: Some(g)))),
          ),
      _giftRepository
          .watchVisibleReservations(_uid)
          .listen(
            (r) => _update(
              r.map((res) => _sources.copyWith(reservations: Some(res))),
            ),
          ),
    ];
    _peopleRepository
        .loadCircle(_groupIds)
        .map((circle) => _sources.copyWith(circle: Some(circle)))
        .run()
        .then(_update);
  }

  Future<Unit> retry() async {
    await Future.wait(_subscriptions.map((s) => s.cancel()));
    _sources = const GiftDetailSources();
    emit(const GiftDetailLoading());
    start();
    return unit;
  }

  void reserve() => _loaded(
    (loaded) =>
        _act(_giftRepository.reserve(gift: loaded.view.gift, uid: _uid)),
  );

  void release() => _act(_giftRepository.cancelReservation(_giftId));

  void markBought() => _act(_giftRepository.markBought(_giftId));

  void cancelPurchase() => _act(_giftRepository.cancelPurchase(_giftId));

  void markGiven() => _loaded(
    (loaded) => _act(
      _giftRepository.markGiven(_giftId),
      celebration: Some(givenFromDetail(loaded.view)),
    ),
  );

  void delete() => _loaded((loaded) {
    _deleting = true;
    emit(loaded.copyWith(isDeleting: true));
    _giftRepository
        .deleteGift(_giftId)
        .match<GiftDetailState>((failure) {
          _deleting = false;
          return switch (_settled(Some(failure))) {
            final GiftDetailLoaded settled => settled.copyWith(
              isDeleting: false,
            ),
            final GiftDetailState other => other,
          };
        }, (_) => const GiftDetailGone(deletedByMe: true))
        .map(emit)
        .run();
  });

  void _act(
    TaskEither<Failure, Unit> action, {
    Option<GivenGift> celebration = const None(),
  }) => _loaded((loaded) {
    emit(loaded.copyWith(isPending: true, celebration: const None()));
    action
        .match(
          (failure) => _settled(Some(failure)),
          (_) => _settled(const None(), celebration: celebration),
        )
        .map(emit)
        .run();
  });

  GiftDetailState _settled(
    Option<Failure> failure, {
    Option<GivenGift> celebration = const None(),
  }) => switch (state) {
    final GiftDetailLoaded loaded => loaded.copyWith(
      isPending: false,
      celebration: celebration,
      actionFailure: failure.match(() => loaded.actionFailure, Some.new),
    ),
    final GiftDetailState other => other,
  };

  void _loaded(void Function(GiftDetailLoaded loaded) action) =>
      switch (state) {
        final GiftDetailLoaded loaded => action(loaded),
        GiftDetailLoading() || GiftDetailGone() || GiftDetailFailed() => null,
      };

  void _update(Either<Failure, GiftDetailSources> result) => emit(
    result.match(GiftDetailFailed.new, (sources) {
      _sources = sources;
      return sources
          .view(giftId: _giftId, uid: _uid, today: DateTime.now())
          .match<GiftDetailState>(
            () => state,
            (found) => found.match(
              () => GiftDetailGone(deletedByMe: _deleting),
              (view) => switch (state) {
                final GiftDetailLoaded loaded => loaded.copyWith(view: view),
                GiftDetailGone() => state,
                GiftDetailLoading() ||
                GiftDetailFailed() => GiftDetailLoaded(view: view),
              },
            ),
          );
    }),
  );

  @override
  Future<void> close() async {
    await Future.wait(_subscriptions.map((s) => s.cancel()));
    return super.close();
  }
}
