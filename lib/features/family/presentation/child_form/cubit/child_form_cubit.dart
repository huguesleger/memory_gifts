import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/child/domain/entities/child_draft.dart';
import 'package:memory_gifts/features/child/domain/entities/child_profile.dart';
import 'package:memory_gifts/features/child/domain/repository/child_repository.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_state.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/useful_info/presentation/useful_info_editing.dart';

class ChildFormCubit extends SafeCubit<ChildFormState> with UsefulInfoEditing {
  ChildFormCubit({
    required String uid,
    required List<String> groupIds,
    required Option<ChildProfile> editing,
    required ChildRepository childRepository,
    required PeopleRepository peopleRepository,
    required ImagePickerService imagePicker,
  }) : _uid = uid,
       _groupIds = groupIds,
       _childRepository = childRepository,
       _peopleRepository = peopleRepository,
       _imagePicker = imagePicker,
       super(
         editing.match(
           () => ChildFormState(groupIds: groupIds),
           (child) => ChildFormState(
             editingId: Some(child.id),
             name: child.displayName,
             birthday: child.birthday.flatMap(
               (b) => b.year.map((y) => DateTime(y, b.month, b.day)),
             ),
             existingPhotoUrl: child.photoUrl,
             otherParentId: Option.fromNullable(
               child.parentIds.where((id) => id != uid).firstOrNull,
             ),
             groupIds: child.groupIds,
             usefulInfo: child.usefulInfo,
           ),
         ),
       );

  final String _uid;
  final List<String> _groupIds;
  final ChildRepository _childRepository;
  final PeopleRepository _peopleRepository;
  final ImagePickerService _imagePicker;

  void start() => _peopleRepository
      .loadCircle(_groupIds)
      .match(
        (failure) => state.copyWith(status: ChildFormFailed(failure)),
        (circle) => state.copyWith(circle: Some(circle)),
      )
      .map(emit)
      .run();

  @override
  UsefulInfo get usefulInfo => state.usefulInfo;

  @override
  void editUsefulInfo(UsefulInfo info) =>
      emit(state.copyWith(usefulInfo: info));

  void updateName(String name) => emit(state.copyWith(name: name));

  void updateBirthday(DateTime date) =>
      emit(state.copyWith(birthday: Some(date)));

  void toggleParent(String id) => emit(
    state.copyWith(
      otherParentId: state.otherParentId == Some(id) ? const None() : Some(id),
    ),
  );

  void toggleGroup(String id) => emit(
    state.copyWith(
      groupIds: state.groupIds.contains(id)
          ? state.groupIds.where((g) => g != id).toList()
          : [...state.groupIds, id],
    ),
  );

  void pickPhoto(PhotoSource source) => _imagePicker
      .pick(source, maxWidth: ImagePickerService.avatarWidth)
      .match(
        (failure) => state.copyWith(status: ChildFormFailed(failure)),
        (photo) => photo.match(
          () => state,
          (bytes) => state.copyWith(photo: Some(bytes)),
        ),
      )
      .map(emit)
      .run();

  void submit() => Option.Do(($) {
    final date = $(state.birthday);
    final name = state.name.trim();
    final draft = ChildDraft(
      displayName: name,
      birthday: Birthday(
        day: date.day,
        month: date.month,
        year: Some(date.year),
      ),
      photo: state.photo,
      keptPhotoUrl: state.existingPhotoUrl,
      parentIds: [
        _uid,
        ...state.otherParentId.match(() => const <String>[], (id) => [id]),
      ],
      groupIds: state.groupIds.where(_groupIds.contains).toList(),
      usefulInfo: state.usefulInfo.trimmed,
    );
    emit(state.copyWith(status: const ChildFormSaving()));
    return state.editingId
        .match(
          () => _childRepository.createChild(draft).map((_) => unit),
          (id) => _childRepository.updateChild(childId: id, draft: draft),
        )
        .match<ChildFormState>(
          (failure) => state.copyWith(status: ChildFormFailed(failure)),
          (_) => state.copyWith(status: ChildFormSaved(name)),
        )
        .map(emit)
        .run();
  });

  Future<Unit> delete() =>
      state.editingId.match(() => Future.value(unit), (id) {
        final name = state.name.trim();
        emit(state.copyWith(status: const ChildFormDeleting()));
        return _childRepository
            .deleteChild(id)
            .match<ChildFormState>(
              (failure) => state.copyWith(status: ChildFormFailed(failure)),
              (_) => state.copyWith(status: ChildFormDeleted(name)),
            )
            .map(emit)
            .map((_) => unit)
            .run();
      });
}
