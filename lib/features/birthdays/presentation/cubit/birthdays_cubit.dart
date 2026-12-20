import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/core/util/skeleton_loading.dart';
import 'package:memory_gifts/features/birthdays/presentation/cubit/birthdays_state.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthdays_sources.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/group_filter.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';

class BirthdaysCubit extends SafeCubit<BirthdaysState> with SkeletonLoading {
  @override
  bool isSkeleton(BirthdaysState state) => state is BirthdaysLoading;

  BirthdaysCubit({
    required String uid,
    required List<String> groupIds,
    required PeopleRepository peopleRepository,
    required GiftRepository giftRepository,
  }) : _uid = uid,
       _groupIds = groupIds,
       _peopleRepository = peopleRepository,
       _giftRepository = giftRepository,
       super(const BirthdaysLoading());

  final String _uid;
  final List<String> _groupIds;
  final PeopleRepository _peopleRepository;
  final GiftRepository _giftRepository;
  BirthdaysSources _sources = const BirthdaysSources();
  GroupFilter _filter = const AllGroups();
  List<StreamSubscription<void>> _subscriptions = const [];

  void start() {
    holdSkeleton();
    _subscriptions = [
      _giftRepository
          .watchVisibleGifts(_uid)
          .listen(
            (result) =>
                _update(result.map((g) => _sources.copyWith(gifts: Some(g)))),
          ),
      _giftRepository
          .watchVisibleReservations(_uid)
          .listen(
            (result) => _update(
              result.map((r) => _sources.copyWith(reservations: Some(r))),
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
    await _cancel();
    _sources = const BirthdaysSources();
    emit(const BirthdaysLoading());
    start();
    return unit;
  }

  void select(GroupFilter filter) {
    _filter = filter;
    _update(Right(_sources));
  }

  Unit _update(Either<Failure, BirthdaysSources> result) {
    emit(
      result.match(BirthdaysFailed.new, (sources) {
        _sources = sources;
        return sources.ready.match<BirthdaysState>(
          () => const BirthdaysLoading(),
          (ready) => BirthdaysLoaded(
            groups: ready.$1.groups,
            filter: _filter,
            peopleCount: peopleIn(ready.$1, const AllGroups()).length,
            sections: monthSections(
              circle: ready.$1,
              gifts: ready.$2,
              reservedIds: ready.$3,
              filter: _filter,
              uid: _uid,
              today: DateTime.now(),
            ),
          ),
        );
      }),
    );
    return unit;
  }

  Future<void> _cancel() => Future.wait(_subscriptions.map((s) => s.cancel()));

  @override
  Future<void> close() async {
    await _cancel();
    return super.close();
  }
}
