import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/services/image/image_picker_service.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';
import 'package:memory_gifts/features/profile/domain/entities/profile_draft.dart';
import 'package:memory_gifts/features/profile/domain/repository/profile_repository.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_state.dart';

class ProfileSetupCubit extends SafeCubit<ProfileSetupState> {
  ProfileSetupCubit({
    required this.authUser,
    required ProfileRepository profileRepository,
    required ImagePickerService imagePicker,
  }) : _profileRepository = profileRepository,
       _imagePicker = imagePicker,
       super(
         ProfileSetupState(
           displayName: authUser.displayName
               .map((name) => name.trim().split(' ').first)
               .getOrElse(() => ''),
         ),
       );

  final AuthUser authUser;
  final ProfileRepository _profileRepository;
  final ImagePickerService _imagePicker;

  void updateBirthday(DateTime birthday) =>
      emit(state.copyWith(birthday: Some(birthday)));

  void pickPhoto(PhotoSource source) => _imagePicker
      .pick(source, maxWidth: ImagePickerService.avatarWidth)
      .match(
        (failure) => state.copyWith(status: ProfileSetupFailed(failure)),
        (photo) => photo.match(
          () => state,
          (bytes) => state.copyWith(photo: Some(bytes)),
        ),
      )
      .map(emit)
      .run();

  void submit() => _createProfile(photo: state.photo, birthday: state.birthday);

  void skip() => _createProfile(photo: const None(), birthday: const None());

  void _createProfile({
    required Option<Uint8List> photo,
    required Option<DateTime> birthday,
  }) {
    emit(state.copyWith(status: const ProfileSetupSubmitting()));
    _validatedName()
        .map(
          (name) => ProfileDraft(
            uid: authUser.uid,
            displayName: name,
            photo: photo,
            birthday: birthday.map(_toBirthday),
          ),
        )
        .toTaskEither()
        .flatMap(_profileRepository.createProfile)
        .match(
          (failure) => state.copyWith(status: ProfileSetupFailed(failure)),
          (_) => state.copyWith(status: const ProfileSetupSubmitting()),
        )
        .map(emit)
        .run();
  }

  Either<Failure, String> _validatedName() => state.displayName.trim().isEmpty
      ? Left(ValidationFailure(t.profileSetup.errors.nameRequired))
      : Right(state.displayName.trim());

  Birthday _toBirthday(DateTime date) =>
      Birthday(day: date.day, month: date.month, year: Some(date.year));
}
