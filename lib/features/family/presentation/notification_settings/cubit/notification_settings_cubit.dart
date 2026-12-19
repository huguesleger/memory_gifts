import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/profile/domain/entities/notification_setting.dart';
import 'package:memory_gifts/features/profile/domain/repository/profile_repository.dart';

class NotificationSettingsCubit extends SafeCubit<Option<Failure>> {
  NotificationSettingsCubit({
    required String uid,
    required ProfileRepository profileRepository,
  }) : _uid = uid,
       _profileRepository = profileRepository,
       super(const None());

  final String _uid;
  final ProfileRepository _profileRepository;

  void toggle(NotificationSetting setting, bool enabled) => _profileRepository
      .updateNotification(uid: _uid, setting: setting, enabled: enabled)
      .match<Option<Failure>>(Some.new, (_) => const None())
      .map(emit)
      .run();
}
