import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';
import 'package:memory_gifts/features/notifications/domain/entities/notification_permission.dart';

abstract class NotificationRepository {
  TaskEither<Failure, NotificationPermission> requestPermission();

  TaskEither<Failure, NotificationPermission> currentPermission();

  TaskEither<Failure, Unit> registerToken(String uid);

  TaskEither<Failure, Unit> unregisterToken(String uid);

  Stream<PushMessage> get foregroundMessages;

  Stream<NotificationTarget> get openedTargets;

  Task<Option<NotificationTarget>> initialTarget();

  TaskEither<Failure, Unit> registerTokenIfGranted(
    String uid,
    NotificationPermission permission,
  ) => switch (permission) {
    NotificationGranted() => registerToken(uid),
    NotificationDenied() => TaskEither.right(unit),
  };

  TaskEither<Failure, Unit> syncToken(String uid) => currentPermission()
      .flatMap((permission) => registerTokenIfGranted(uid, permission));
}
