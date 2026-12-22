import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_cubit.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/info_kind.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/profile_texts.dart';
import 'package:memory_gifts/features/profile/data/useful_info_mapper.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/profile/domain/entities/profile_update.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/profile/domain/repository/profile_repository.dart';
import 'package:memory_gifts/features/useful_info/presentation/useful_info_editing.dart';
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

  test('ajoute, retire et enregistre les infos utiles seules', () async {
    final profiles = _Profiles();
    when(() => profiles.updateProfile(any())).thenReturn(TaskEither.of(unit));
    final draft = _Draft()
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
    final cubit = MyProfileCubit(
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
    )..changeName('Camille B');
    await cubit.saveUsefulInfo(draft.usefulInfo);
    final update =
        verify(() => profiles.updateProfile(captureAny())).captured.single
            as ProfileUpdate;
    const expected = UsefulInfo(
      top: 'M',
      colors: ['camel'],
      allergies: ['Laine'],
      owned: ['Machine à café'],
    );
    expect(update.usefulInfo, expected);
    expect(update.displayName, 'Camille');
    expect(update.photo, isA<KeepPhoto>());
    expect(cubit.state.status, isA<InfoSaved>());
    expect(cubit.state.usefulInfo, expected);
    expect(cubit.state.displayName, 'Camille B');
  });

  test('résume chaque info et compte celles remplies', () {
    const info = UsefulInfo(
      top: 'L',
      bottom: '42',
      shoes: '43',
      colors: ['navy', 'forest'],
      owned: ['Kindle', 'machine à café'],
    );
    expect(infoSummary(const SizesInfo(), info), 'Haut L, bas 42, pointure 43');
    expect(
      infoSummary(const SizesInfo(), const UsefulInfo(shoes: '43')),
      'Pointure 43',
    );
    expect(infoSummary(const ColorsInfo(), info), 'Bleu nuit, vert sapin');
    expect(infoSummary(const AllergiesInfo(), info), '');
    expect(infoSummary(const OwnedInfo(), info), 'Kindle, machine à café');
    expect(filledCount(info), 3);
  });
}

class _Draft with UsefulInfoEditing {
  UsefulInfo _info = const UsefulInfo();

  @override
  UsefulInfo get usefulInfo => _info;

  @override
  void editUsefulInfo(UsefulInfo info) => _info = info;
}
