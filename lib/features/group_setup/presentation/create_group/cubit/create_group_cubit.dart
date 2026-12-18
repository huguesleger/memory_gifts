import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/group_setup/presentation/create_group/cubit/create_group_state.dart';

class CreateGroupCubit extends SafeCubit<CreateGroupState> {
  CreateGroupCubit({required GroupRepository groupRepository})
    : _groupRepository = groupRepository,
      super(const CreateGroupState());

  final GroupRepository _groupRepository;

  void updateName(String name) => emit(state.copyWith(name: name));

  void submit() {
    emit(state.copyWith(status: const CreateGroupSubmitting()));
    _groupRepository
        .createGroup(state.name.trim())
        .match(
          (failure) => state.copyWith(status: CreateGroupFailed(failure)),
          (_) => state.copyWith(status: const CreateGroupSubmitting()),
        )
        .map(emit)
        .run();
  }
}
