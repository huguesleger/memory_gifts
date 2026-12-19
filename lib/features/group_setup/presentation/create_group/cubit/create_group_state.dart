import 'package:memory_gifts/core/failures/failure.dart';

sealed class CreateGroupStatus {
  const CreateGroupStatus();
}

class CreateGroupEditing extends CreateGroupStatus {
  const CreateGroupEditing();
}

class CreateGroupSubmitting extends CreateGroupStatus {
  const CreateGroupSubmitting();
}

class CreateGroupDone extends CreateGroupStatus {
  const CreateGroupDone();
}

class CreateGroupFailed extends CreateGroupStatus {
  const CreateGroupFailed(this.failure);

  final Failure failure;
}

class CreateGroupState {
  const CreateGroupState({
    this.name = '',
    this.status = const CreateGroupEditing(),
  });

  final String name;
  final CreateGroupStatus status;

  bool get isSubmitting =>
      status is CreateGroupSubmitting || status is CreateGroupDone;

  bool get canSubmit => name.trim().isNotEmpty && !isSubmitting;

  CreateGroupState copyWith({String? name, CreateGroupStatus? status}) =>
      CreateGroupState(
        name: name ?? this.name,
        status: status ?? const CreateGroupEditing(),
      );
}
