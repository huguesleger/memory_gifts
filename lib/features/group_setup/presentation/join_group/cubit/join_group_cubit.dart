import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/cubit/join_group_state.dart';

class JoinGroupCubit extends SafeCubit<JoinGroupState> {
  JoinGroupCubit({required GroupRepository groupRepository})
    : _groupRepository = groupRepository,
      super(const JoinGroupState());

  final GroupRepository _groupRepository;

  void updateCode(String code) {
    emit(state.copyWith(code: code, preview: const PreviewIdle()));
    if (state.isComplete) _preview(code);
  }

  void submit() {
    emit(state.copyWith(status: const JoinGroupSubmitting()));
    _groupRepository
        .joinGroup(state.code)
        .match(
          (failure) => state.copyWith(status: JoinGroupFailed(failure)),
          (_) => state.copyWith(status: const JoinGroupSubmitting()),
        )
        .map(emit)
        .run();
  }

  void _preview(String code) {
    emit(state.copyWith(preview: const PreviewLoading()));
    _groupRepository
        .previewGroup(code)
        .match<GroupPreview>(PreviewFailed.new, PreviewFound.new)
        .map(
          (preview) =>
              state.code == code ? state.copyWith(preview: preview) : state,
        )
        .map(emit)
        .run();
  }
}
