import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';

abstract class InboxRepository {
  Stream<Either<Failure, List<AppNotification>>> watchInbox(String uid);

  TaskEither<Failure, Unit> markRead(String uid, List<String> ids);
}
