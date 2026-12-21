import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/core/util/skeleton_loading.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_state.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';

class GroupDetailCubit extends SafeCubit<GroupDetailState>
    with SkeletonLoading {
  @override
  bool isSkeleton(GroupDetailState state) => state is GroupDetailLoading;

  GroupDetailCubit({
    required String groupId,
    required String uid,
    required GroupRepository groupRepository,
    required PeopleRepository peopleRepository,
    required GiftRepository giftRepository,
  }) : _groupId = groupId,
       _uid = uid,
       _groupRepository = groupRepository,
       _peopleRepository = peopleRepository,
       _giftRepository = giftRepository,
       super(const GroupDetailLoading());

  final String _groupId;
  final String _uid;
  final GroupRepository _groupRepository;
  final PeopleRepository _peopleRepository;
  final GiftRepository _giftRepository;
  List<StreamSubscription<void>> _subscriptions = const [];
  List<Gift> _gifts = const [];
  List<Reservation> _reservations = const [];
  Option<FamilyGroup> _group = const None();
  Option<List<Person>> _people = const None();
  Option<String> _membership = const None();
  bool _isLeaving = false;

  void start() {
    holdSkeleton();
    _subscriptions = [
      _groupRepository.watchGroup(_groupId).listen(_onGroup),
      _giftRepository.watchVisibleGifts(_uid).listen(_onGifts),
      _giftRepository.watchVisibleReservations(_uid).listen(_onReservations),
    ];
  }

  void rename(String name) => _run(
    _groupRepository.renameGroup(groupId: _groupId, name: name.trim()),
    const GroupRenamed(),
  );

  void regenerateCode() =>
      _run(_groupRepository.regenerateCode(_groupId), const CodeRegenerated());

  void promote(Person member) => _run(
    _groupRepository.promoteMember(groupId: _groupId, memberId: member.id),
    MemberPromoted(member.displayName),
  );

  void remove(Person member) => _run(
    _groupRepository.removeMember(groupId: _groupId, memberId: member.id),
    MemberRemoved(member.displayName),
  );

  void leave() =>
      _leave(_groupRepository.removeMember(groupId: _groupId, memberId: _uid));

  void handOverAndLeave(Person next) => _leave(
    _groupRepository
        .promoteMember(groupId: _groupId, memberId: next.id)
        .flatMap(
          (_) =>
              _groupRepository.removeMember(groupId: _groupId, memberId: _uid),
        ),
  );

  void _leave(TaskEither<Failure, Unit> action) {
    _isLeaving = true;
    _emitLoaded((state) => state.copyWith(isBusy: true, isLeaving: true));
    action
        .match<GroupDetailState>((failure) {
          _isLeaving = false;
          return _loaded(
            (state) => state.copyWith(
              isBusy: false,
              isLeaving: false,
              feedback: Some(GroupActionFailed(failure)),
            ),
          );
        }, (_) => const GroupDetailGone(hasLeft: true))
        .map(emit)
        .run();
  }

  void _run(TaskEither<Failure, Unit> action, GroupFeedback success) {
    _emitLoaded((state) => state.copyWith(isBusy: true));
    action
        .match<GroupFeedback>(GroupActionFailed.new, (_) => success)
        .map(
          (feedback) => _loaded(
            (state) => state.copyWith(isBusy: false, feedback: Some(feedback)),
          ),
        )
        .map(emit)
        .run();
  }

  void _onGroup(Either<Failure, Option<FamilyGroup>> result) => _isLeaving
      ? null
      : result.match(
          (failure) => emit(GroupDetailFailed(failure)),
          (group) => group.match(
            () => emit(const GroupDetailGone(hasLeft: false)),
            (value) {
              _group = Some(value);
              _refreshPeopleWhenNeeded(value);
              emit(_loaded((state) => state.copyWith(group: value)));
            },
          ),
        );

  void _onGifts(Either<Failure, List<Gift>> result) => result.map((gifts) {
    _gifts = gifts;
    _whenLoaded((state) => state.copyWith(gifts: gifts));
  });

  void _onReservations(Either<Failure, List<Reservation>> result) =>
      result.map((reservations) {
        _reservations = reservations;
        _whenLoaded((state) => state.copyWith(reservations: reservations));
      });

  void _whenLoaded(GroupDetailLoaded Function(GroupDetailLoaded) update) =>
      switch (state) {
        final GroupDetailLoaded current when !_isLeaving => emit(
          update(current),
        ),
        GroupDetailLoaded() ||
        GroupDetailLoading() ||
        GroupDetailFailed() ||
        GroupDetailGone() => null,
      };

  void _refreshPeopleWhenNeeded(FamilyGroup group) {
    final key = ([...group.memberIds, ...group.childIds]..sort()).join(',');
    if (_membership != Some(key)) {
      _membership = Some(key);
      _peopleRepository
          .loadPeople([_groupId])
          .match<GroupDetailState>(GroupDetailFailed.new, (people) {
            _people = Some(people);
            return _loaded((state) => state.copyWith(people: people));
          })
          .map(emit)
          .run();
    }
  }

  void _emitLoaded(GroupDetailLoaded Function(GroupDetailLoaded) update) =>
      emit(_loaded(update));

  GroupDetailState _loaded(
    GroupDetailLoaded Function(GroupDetailLoaded) update,
  ) => switch (state) {
    final GroupDetailLoaded current => update(current),
    GroupDetailLoading() ||
    GroupDetailFailed() ||
    GroupDetailGone() => Option.Do(
      ($) => GroupDetailLoaded(
        group: $(_group),
        people: $(_people),
        gifts: _gifts,
        reservations: _reservations,
      ),
    ).match<GroupDetailState>(() => const GroupDetailLoading(), update),
  };

  @override
  Future<void> close() async {
    await Future.wait(_subscriptions.map((s) => s.cancel()));
    return super.close();
  }
}
