import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';

sealed class GroupPreview {
  const GroupPreview();
}

class PreviewIdle extends GroupPreview {
  const PreviewIdle();
}

class PreviewLoading extends GroupPreview {
  const PreviewLoading();
}

class PreviewFound extends GroupPreview {
  const PreviewFound(this.name);

  final String name;
}

class PreviewFailed extends GroupPreview {
  const PreviewFailed(this.failure);

  final Failure failure;
}

sealed class JoinGroupStatus {
  const JoinGroupStatus();
}

class JoinGroupEditing extends JoinGroupStatus {
  const JoinGroupEditing();
}

class JoinGroupSubmitting extends JoinGroupStatus {
  const JoinGroupSubmitting();
}

class JoinGroupDone extends JoinGroupStatus {
  const JoinGroupDone();
}

class JoinGroupFailed extends JoinGroupStatus {
  const JoinGroupFailed(this.failure);

  final Failure failure;
}

class JoinGroupState {
  const JoinGroupState({
    this.code = '',
    this.preview = const PreviewIdle(),
    this.status = const JoinGroupEditing(),
  });

  final String code;
  final GroupPreview preview;
  final JoinGroupStatus status;

  bool get isComplete => code.length == GroupRepository.codeLength;

  bool get isSubmitting =>
      status is JoinGroupSubmitting || status is JoinGroupDone;

  bool get canSubmit => preview is PreviewFound && !isSubmitting;

  JoinGroupState copyWith({
    String? code,
    GroupPreview? preview,
    JoinGroupStatus? status,
  }) => JoinGroupState(
    code: code ?? this.code,
    preview: preview ?? this.preview,
    status: status ?? const JoinGroupEditing(),
  );
}
