import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/core/util/skeleton_loading.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';
import 'package:memory_gifts/features/reservations/presentation/cubit/reservations_state.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_feedback.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_filter.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservations_sources.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_texts.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';

class ReservationsCubit extends SafeCubit<ReservationsState>
    with SkeletonLoading {
  @override
  bool isSkeleton(ReservationsState state) => state is ReservationsLoading;

  ReservationsCubit({
    required String uid,
    required List<String> groupIds,
    required PeopleRepository peopleRepository,
    required GiftRepository giftRepository,
  }) : _uid = uid,
       _groupIds = groupIds,
       _peopleRepository = peopleRepository,
       _giftRepository = giftRepository,
       super(const ReservationsLoading());

  final String _uid;
  final List<String> _groupIds;
  final PeopleRepository _peopleRepository;
  final GiftRepository _giftRepository;
  ReservationsSources _sources = const ReservationsSources();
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
    refreshPeople();
  }

  Future<Unit> retry() async {
    await Future.wait(_subscriptions.map((s) => s.cancel()));
    _sources = const ReservationsSources();
    emit(const ReservationsLoading());
    start();
    return unit;
  }

  Future<Unit> refreshPeople() => _peopleRepository
      .loadPeople(_groupIds)
      .map((people) => _sources.copyWith(people: Some(people)))
      .run()
      .then(_update);

  void select(ReservationFilter filter) => switch (state) {
    final ReservationsLoaded loaded => emit(loaded.copyWith(filter: filter)),
    ReservationsLoading() || ReservationsFailed() => null,
  };

  void markBought(String giftId) =>
      _act(giftId, _giftRepository.markBought(giftId), MarkedBought(giftId));

  void markGiven(ReservedItem item) => _act(
    item.gift.id,
    _giftRepository.markGiven(item.gift.id),
    MarkedGiven(item.gift.id, givenFromItem(item)),
  );

  void _act(
    String giftId,
    TaskEither<Failure, Unit> action,
    ReservationFeedback success,
  ) => _whenLoaded((loaded) {
    emit(loaded.copyWith(pendingIds: [...loaded.pendingIds, giftId]));
    action
        .match<ReservationFeedback>(
          (failure) => ActionFailed(giftId, failure),
          (_) => success,
        )
        .map((feedback) => _settled(giftId, feedback))
        .map(emit)
        .run();
  });

  void _whenLoaded(void Function(ReservationsLoaded loaded) action) =>
      switch (state) {
        final ReservationsLoaded loaded => action(loaded),
        ReservationsLoading() || ReservationsFailed() => null,
      };

  ReservationsState _settled(String giftId, ReservationFeedback feedback) =>
      switch (state) {
        final ReservationsLoaded loaded => loaded.copyWith(
          pendingIds: loaded.pendingIds.where((id) => id != giftId).toList(),
          feedback: Some(feedback),
        ),
        ReservationsLoading() || ReservationsFailed() => state,
      };

  Unit _update(Either<Failure, ReservationsSources> result) {
    emit(
      result.match(ReservationsFailed.new, (sources) {
        _sources = sources;
        return sources
            .overview(uid: _uid, today: DateTime.now())
            .match<ReservationsState>(
              () => state,
              (overview) => switch (state) {
                final ReservationsLoaded loaded => loaded.copyWith(
                  overview: overview,
                ),
                ReservationsLoading() ||
                ReservationsFailed() => ReservationsLoaded(overview: overview),
              },
            );
      }),
    );
    return unit;
  }

  @override
  Future<void> close() async {
    await Future.wait(_subscriptions.map((s) => s.cancel()));
    return super.close();
  }
}
