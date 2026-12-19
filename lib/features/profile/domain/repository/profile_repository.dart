import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/profile/domain/entities/notification_setting.dart';
import 'package:memory_gifts/features/profile/domain/entities/profile_draft.dart';
import 'package:memory_gifts/features/profile/domain/entities/profile_update.dart';

abstract class ProfileRepository {
  Stream<Either<Failure, Option<AppUser>>> watchProfile(String uid);

  TaskEither<Failure, Unit> createProfile(ProfileDraft draft);

  TaskEither<Failure, Unit> updateProfile(ProfileUpdate update);

  TaskEither<Failure, Unit> updateNotification({
    required String uid,
    required NotificationSetting setting,
    required bool enabled,
  });
}
