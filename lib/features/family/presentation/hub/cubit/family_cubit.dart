import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/core/util/skeleton_loading.dart';
import 'package:memory_gifts/features/child/domain/repository/child_repository.dart';
import 'package:memory_gifts/features/family/presentation/hub/cubit/family_state.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_sources.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';

class FamilyCubit extends SafeCubit<FamilyState> with SkeletonLoading {
  @override
  bool isSkeleton(FamilyState state) => state is FamilyLoading;

  FamilyCubit({
    required String uid,
    required List<String> groupIds,
    required GroupRepository groupRepository,
    required PeopleRepository peopleRepository,
    required ChildRepository childRepository,
  }) : _uid = uid,
       _groupIds = groupIds,
       _groupRepository = groupRepository,
       _peopleRepository = peopleRepository,
       _childRepository = childRepository,
       super(const FamilyLoading());

  final String _uid;
  final List<String> _groupIds;
  final GroupRepository _groupRepository;
  final PeopleRepository _peopleRepository;
  final ChildRepository _childRepository;
  FamilySources _sources = const FamilySources();
  Option<String> _loadedMembership = const None();
  List<StreamSubscription<void>> _subscriptions = const [];

  void start() {
    holdSkeleton();
    _subscriptions = [
      for (final groupId in _groupIds)
        _groupRepository
            .watchGroup(groupId)
            .listen(
              (result) => _update(
                result.map((group) => _sources.withGroup(groupId, group)),
              ),
            ),
      _childRepository
          .watchChildrenOf(_uid)
          .listen((result) => _update(result.map(_sources.withChildren))),
    ];
  }

  Future<Unit> retry() async {
    await Future.wait(_subscriptions.map((s) => s.cancel()));
    _sources = const FamilySources();
    _loadedMembership = const None();
    emit(const FamilyLoading());
    start();
    return unit;
  }

  Future<Unit> refreshPeople() => _peopleRepository
      .loadPeople(_groupIds)
      .map((people) => _sources.withPeople(people))
      .run()
      .then(_update);

  Unit _update(Either<Failure, FamilySources> result) {
    emit(
      result.match(FamilyFailed.new, (sources) {
        _sources = sources;
        return sources
            .overview(uid: _uid, groupIds: _groupIds)
            .match<FamilyState>(() => const FamilyLoading(), FamilyLoaded.new);
      }),
    );
    _refreshWhenMembershipChanges();
    return unit;
  }

  void _refreshWhenMembershipChanges() {
    final loaded = _groupIds.every(_sources.groups.containsKey);
    final key = _sources.membershipKey();
    if (loaded && _loadedMembership != Some(key)) {
      _loadedMembership = Some(key);
      refreshPeople();
    }
  }

  @override
  Future<void> close() async {
    await Future.wait(_subscriptions.map((s) => s.cancel()));
    return super.close();
  }
}
