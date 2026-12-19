import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/notifications/domain/repository/notification_repository.dart';
import 'package:memory_gifts/features/notifications_setup/presentation/cubit/notifications_setup_state.dart';

class NotificationsSetupCubit extends SafeCubit<NotificationsSetupState> {
  NotificationsSetupCubit({
    required this.uid,
    required NotificationRepository notificationRepository,
  }) : _notificationRepository = notificationRepository,
       super(const NotificationsSetupIdle());

  final String uid;
  final NotificationRepository _notificationRepository;

  void enable() {
    emit(const NotificationsSetupRequesting());
    _notificationRepository
        .requestPermission()
        .flatMap(
          (permission) =>
              _notificationRepository.registerTokenIfGranted(uid, permission),
        )
        .match(
          (_) => const NotificationsSetupDone(),
          (_) => const NotificationsSetupDone(),
        )
        .map(emit)
        .run();
  }

  void skip() => emit(const NotificationsSetupDone());
}
