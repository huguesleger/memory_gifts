import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';
import 'package:memory_gifts/features/profile/domain/entities/profile_update.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/profile/domain/repository/profile_repository.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/profile_tab.dart';

class MyProfileCubit extends SafeCubit<MyProfileState> {
  MyProfileCubit({
    required AppUser user,
    required ProfileRepository profileRepository,
    required ImagePickerService imagePicker,
  }) : _user = user,
       _profileRepository = profileRepository,
       _imagePicker = imagePicker,
       super(
         MyProfileState(
           uid: user.uid,
           displayName: user.displayName,
           birthday: user.birthday.map(_toDate),
           currentPhotoUrl: user.photoUrl,
           usefulInfo: user.usefulInfo,
         ),
       );

  final AppUser _user;
  final ProfileRepository _profileRepository;
  final ImagePickerService _imagePicker;

  void changeName(String value) => _edit(state.copyWith(displayName: value));

  void changeBirthday(DateTime value) =>
      _edit(state.copyWith(birthday: Some(value)));

  void selectTab(ProfileTab tab) => emit(state.copyWith(tab: tab));

  Future<Unit> saveUsefulInfo(UsefulInfo info) {
    emit(state.copyWith(status: const InfoSaving()));
    return _profileRepository
        .updateProfile(
          ProfileUpdate(
            uid: _user.uid,
            displayName: _user.displayName,
            birthday: _user.birthday,
            photo: const KeepPhoto(),
            usefulInfo: info.trimmed,
          ),
        )
        .match(
          (failure) => state.copyWith(status: ProfileSaveFailed(failure)),
          (_) => state.copyWith(
            usefulInfo: info.trimmed,
            status: const InfoSaved(),
          ),
        )
        .map(emit)
        .map((_) => unit)
        .run();
  }

  void removePhoto() => _edit(state.copyWith(photo: const RemovePhoto()));

  Future<Unit> pickPhoto(PhotoSource source) => _imagePicker
      .pick(source, maxWidth: ImagePickerService.avatarWidth)
      .match(
        (failure) => state.copyWith(status: ProfileSaveFailed(failure)),
        (photo) => photo.match(
          () => state,
          (bytes) => state.copyWith(
            photo: NewPhoto(bytes),
            status: const ProfileEditing(),
          ),
        ),
      )
      .map(emit)
      .map((_) => unit)
      .run();

  Future<Unit> save() => state.displayName.trim().isEmpty
      ? Future.value(_emitUnit(state.copyWith(showErrors: true)))
      : _save();

  Future<Unit> _save() {
    emit(state.copyWith(showErrors: true, status: const ProfileSaving()));
    return _profileRepository
        .updateProfile(
          ProfileUpdate(
            uid: _user.uid,
            displayName: state.displayName.trim(),
            birthday: state.birthday.map(_toBirthday),
            photo: state.photo,
            usefulInfo: state.usefulInfo.trimmed,
          ),
        )
        .match(
          (failure) => state.copyWith(status: ProfileSaveFailed(failure)),
          (_) => state.copyWith(status: const ProfileSaved()),
        )
        .map(emit)
        .map((_) => unit)
        .run();
  }

  void _edit(MyProfileState next) =>
      emit(next.copyWith(status: const ProfileEditing()));

  Unit _emitUnit(MyProfileState next) {
    emit(next);
    return unit;
  }
}

DateTime _toDate(Birthday birthday) =>
    DateTime(birthday.year.getOrElse(() => 2000), birthday.month, birthday.day);

Birthday _toBirthday(DateTime date) =>
    Birthday(day: date.day, month: date.month, year: Some(date.year));
