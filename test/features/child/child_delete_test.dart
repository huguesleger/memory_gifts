import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/features/child/domain/entities/child_profile.dart';
import 'package:memory_gifts/features/child/domain/repository/child_repository.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_cubit.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_state.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';
import 'package:mocktail/mocktail.dart';

class _Children extends Mock implements ChildRepository {}

class _People extends Mock implements PeopleRepository {}

class _Picker extends Mock implements ImagePickerService {}

const _sacha = ChildProfile(
  id: 'c1',
  displayName: 'Sacha',
  photoUrl: None(),
  birthday: None(),
  parentIds: ['me'],
  groupIds: ['g1'],
);

ChildFormCubit _cubit(_Children children) => ChildFormCubit(
  uid: 'me',
  groupIds: const ['g1'],
  editing: const Some(_sacha),
  childRepository: children,
  peopleRepository: _People(),
  imagePicker: _Picker(),
);

void main() {
  test('supprime l’enfant et annonce son prénom', () async {
    final children = _Children();
    when(() => children.deleteChild('c1')).thenReturn(TaskEither.of(unit));
    final cubit = _cubit(children);
    await cubit.delete();
    expect(cubit.state.status, const ChildFormDeleted('Sacha'));
  });

  test('signale l’échec et rend la main', () async {
    final children = _Children();
    when(
      () => children.deleteChild('c1'),
    ).thenReturn(TaskEither.left(const PermissionFailure('refusé')));
    final cubit = _cubit(children);
    await cubit.delete();
    expect(cubit.state.status, isA<ChildFormFailed>());
    expect(cubit.state.isBusy, isFalse);
  });
}
