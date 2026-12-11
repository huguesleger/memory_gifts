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
  })  : _profileRepository = profileRepository,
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

  void updateName(String name) => emit(state.copyWith(displayName: name));

  void updateDay(Option<int> day) => emit(state.copyWith(day: day));

  void updateMonth(Option<int> month) => emit(state.copyWith(month: month));

  void updateYear(String year) =>
      emit(state.copyWith(year: Option.fromNullable(int.tryParse(year))));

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

  void submit() {
    emit(state.copyWith(status: const ProfileSetupSubmitting()));
    _validatedDraft()
        .toTaskEither()
        .flatMap(_profileRepository.createProfile)
        .match(
          (failure) => state.copyWith(status: ProfileSetupFailed(failure)),
          (_) => state.copyWith(status: const ProfileSetupSubmitting()),
        )
        .map(emit)
        .run();
  }

  Either<Failure, ProfileDraft> _validatedDraft() => _validatedName()
      .flatMap((_) => _validatedBirthday())
      .map(
        (birthday) => ProfileDraft(
          uid: authUser.uid,
          displayName: state.displayName.trim(),
          photo: state.photo,
          birthday: birthday,
        ),
      );

  Either<Failure, String> _validatedName() =>
      state.displayName.trim().isEmpty
          ? Left(ValidationFailure(t.profileSetup.errors.nameRequired))
          : Right(state.displayName.trim());

  Either<Failure, Option<Birthday>> _validatedBirthday() =>
      switch ((state.day, state.month)) {
        (None(), None()) => const Right(None()),
        (Some(value: final day), Some(value: final month)) =>
          _isValidDate(day, month)
              ? _validatedYear().map(
                  (year) =>
                      Some(Birthday(day: day, month: month, year: year)),
                )
              : Left(ValidationFailure(
                  t.profileSetup.errors.invalidBirthday,
                )),
        (Some(), None()) || (None(), Some()) => Left(
            ValidationFailure(t.profileSetup.errors.incompleteBirthday),
          ),
      };

  Either<Failure, Option<int>> _validatedYear() => state.year.match(
        () => const Right(None()),
        (year) => year >= 1900 && year <= DateTime.now().year
            ? Right(Some(year))
            : Left(ValidationFailure(t.profileSetup.errors.invalidYear)),
      );

  bool _isValidDate(int day, int month) =>
      DateTime(2000, month, day).month == month;
}
