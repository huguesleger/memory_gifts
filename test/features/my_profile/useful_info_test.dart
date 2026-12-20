import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_cubit.dart';
import 'package:memory_gifts/features/profile/data/useful_info_mapper.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/profile/domain/entities/profile_update.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/profile/domain/repository/profile_repository.dart';
import 'package:mocktail/mocktail.dart';

class _Profiles extends Mock implements ProfileRepository {}

class _Picker extends Mock implements ImagePickerService {}

class _FakeUpdate extends Fake implements ProfileUpdate {}

void main() {
  setUpAll(() => registerFallbackValue(_FakeUpdate()));

  test('relit ce qui a été écrit et ignore les valeurs invalides', () {
    const info = UsefulInfo(
      top: 'M',
      shoes: '39',
      colors: ['navy'],
      allergies: ['Laine'],
      owned: ['Kindle'],
    );
    expect(usefulInfoFromJson({'usefulInfo': usefulInfoToJson(info)}), info);
    expect(usefulInfoFromJson({'usefulInfo': 'cassé'}), const UsefulInfo());
    expect(
      usefulInfoFromJson({
        'usefulInfo': {
          'colors': ['navy', 3],
        },
      }).colors,
      ['navy'],
    );
  });

  test('ajoute, retire et enregistre les infos utiles', () async {
    final profiles = _Profiles();
    when(() => profiles.updateProfile(any())).thenReturn(TaskEither.of(unit));
    final cubit =
        MyProfileCubit(
            user: const AppUser(
              uid: 'camille',
              displayName: 'Camille',
              photoUrl: None(),
              birthday: None(),
              groupIds: [],
              remindersEnabled: true,
              reservationAlertsEnabled: true,
              newMemberAlertsEnabled: false,
            ),
            profileRepository: profiles,
            imagePicker: _Picker(),
          )
          ..changeTop(' M ')
          ..toggleColor('navy')
          ..toggleColor('camel')
          ..toggleColor('navy')
          ..addAllergy(' Laine ')
          ..addAllergy('Laine')
          ..addAllergy('  ')
          ..addOwned('Kindle')
          ..addOwned('Machine à café')
          ..removeOwned('Kindle');
    await cubit.save();
    final update =
        verify(() => profiles.updateProfile(captureAny())).captured.single
            as ProfileUpdate;
    expect(
      update.usefulInfo,
      const UsefulInfo(
        top: 'M',
        colors: ['camel'],
        allergies: ['Laine'],
        owned: ['Machine à café'],
      ),
    );
  });
}
