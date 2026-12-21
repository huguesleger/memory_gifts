import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/core/util/skeleton_loading.dart';
import 'package:memory_gifts/features/child/domain/repository/child_repository.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/home/presentation/cubit/home_state.dart';
import 'package:memory_gifts/features/home/presentation/model/home_sources.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';

class HomeCubit extends SafeCubit<HomeState> with SkeletonLoading {
  @override
  bool isSkeleton(HomeState state) => state is HomeLoading;

  HomeCubit({
    required String uid,
    required List<String> groupIds,
    required PeopleRepository peopleRepository,
    required GiftRepository giftRepository,
    required GroupRepository groupRepository,
    required ChildRepository childRepository,
  }) : _uid = uid,
       _groupIds = groupIds,
       _peopleRepository = peopleRepository,
       _giftRepository = giftRepository,
       _groupRepository = groupRepository,
       _childRepository = childRepository,
       super(const HomeLoading());

  final String _uid;
  final List<String> _groupIds;
  final PeopleRepository _peopleRepository;
  final GiftRepository _giftRepository;
  final GroupRepository _groupRepository;
  final ChildRepository _childRepository;
  HomeSources _sources = const HomeSources();
  List<StreamSubscription<void>> _subscriptions = const [];

  void start() {
    holdSkeleton();
    _subscriptions = [
      _giftRepository
          .watchVisibleGifts(_uid)
          .listen(
            (result) => _update(
              result.map((gifts) => _sources.copyWith(gifts: Some(gifts))),
            ),
          ),
      _giftRepository
          .watchVisibleReservations(_uid)
          .listen(
            (result) => _update(
              result.map(
                (reservations) =>
                    _sources.copyWith(reservations: Some(reservations)),
              ),
            ),
          ),
      for (final groupId in _groupIds)
        _groupRepository
            .watchGroup(groupId)
            .skip(1)
            .listen((_) => refreshPeople()),
      _childRepository
          .watchChildrenOf(_uid)
          .skip(1)
          .listen((_) => refreshPeople()),
    ];
    refreshPeople();
  }

  Future<Unit> retry() async {
    await Future.wait(_subscriptions.map((s) => s.cancel()));
    _sources = const HomeSources();
    emit(const HomeLoading());
    start();
    return unit;
  }

  Future<Unit> refreshPeople() => _peopleRepository
      .loadPeople(_groupIds)
      .map((people) => _sources.copyWith(people: Some(people)))
      .run()
      .then(_update);

  Unit _update(Either<Failure, HomeSources> result) {
    emit(
      result.match(HomeFailed.new, (sources) {
        _sources = sources;
        return sources
            .overview(uid: _uid, today: DateTime.now())
            .match<HomeState>(() => const HomeLoading(), HomeLoaded.new);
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
