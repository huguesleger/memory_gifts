import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/cubit/group_ready_state.dart';

class GroupReadyCubit extends SafeCubit<GroupReadyState> {
  GroupReadyCubit({
    required GroupRepository groupRepository,
    required this.groupId,
  }) : _groupRepository = groupRepository,
       super(const GroupReadyLoading());

  final GroupRepository _groupRepository;
  final String groupId;
  Option<StreamSubscription<GroupReadyState>> _subscription = const None();

  void start() => _subscription = Some(
    _groupRepository
        .watchGroup(groupId)
        .map(
          (result) => result.match<GroupReadyState>(
            GroupReadyFailed.new,
            (group) => group.match(
              () => GroupReadyFailed(NotFoundFailure('Group $groupId')),
              GroupReadyLoaded.new,
            ),
          ),
        )
        .listen(emit),
  );

  @override
  Future<void> close() async {
    await _subscription.match(
      () async {},
      (subscription) => subscription.cancel(),
    );
    return super.close();
  }
}
