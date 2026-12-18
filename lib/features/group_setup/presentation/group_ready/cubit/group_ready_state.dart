import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';

sealed class GroupReadyState {
  const GroupReadyState();
}

class GroupReadyLoading extends GroupReadyState {
  const GroupReadyLoading();
}

class GroupReadyLoaded extends GroupReadyState {
  const GroupReadyLoaded(this.group);

  final FamilyGroup group;
}

class GroupReadyFailed extends GroupReadyState {
  const GroupReadyFailed(this.failure);

  final Failure failure;
}
