import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_cubit.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';
import 'package:memory_gifts/features/profile/domain/entities/profile_update.dart';
import 'package:memory_gifts/features/profile/domain/repository/profile_repository.dart';
import 'package:mocktail/mocktail.dart';

class _Profiles extends Mock implements ProfileRepository {}

class _Picker extends Mock implements ImagePickerService {}

class _FakeUpdate extends Fake implements ProfileUpdate {}

const _user = AppUser(
  uid: 'camille',
  displayName: 'Camille',
  photoUrl: Some('https://exemple.fr/avatar.jpg'),
  birthday: Some(Birthday(day: 1, month: 9, year: Some(1991))),
  groupIds: ['g1'],
  remindersEnabled: true,
  reservationAlertsEnabled: true,
  newMemberAlertsEnabled: false,
);

void main() {
  setUpAll(() => registerFallbackValue(_FakeUpdate()));

  late _Profiles profiles;
  late MyProfileCubit cubit;

  setUp(() {
    profiles = _Profiles();
    when(() => profiles.updateProfile(any())).thenReturn(TaskEither.of(unit));
    cubit = MyProfileCubit(
      user: _user,
      profileRepository: profiles,
      imagePicker: _Picker(),
    );
  });

  test('part du profil actuel', () {
    expect(cubit.state.displayName, 'Camille');
    expect(cubit.state.birthday, Some(DateTime(1991, 9, 1)));
    expect(cubit.state.hasPhoto, isTrue);
  });

  test('enregistre le prénom, la date et le retrait de la photo', () async {
    cubit
      ..changeName('  Cam ')
      ..changeBirthday(DateTime(1990, 3, 4))
      ..removePhoto();
    await cubit.save();
    final update =
        verify(() => profiles.updateProfile(captureAny())).captured.single
            as ProfileUpdate;
    expect(update.displayName, 'Cam');
    expect(
      update.birthday,
      const Some(Birthday(day: 4, month: 3, year: Some(1990))),
    );
    expect(update.photo, isA<RemovePhoto>());
    expect(cubit.state.status, isA<ProfileSaved>());
  });

  test('refuse un prénom vide', () async {
    cubit.changeName('  ');
    await cubit.save();
    verifyNever(() => profiles.updateProfile(any()));
    expect(cubit.state.hasNameError, isTrue);
  });
}
