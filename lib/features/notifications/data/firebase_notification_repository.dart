import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_mapper.dart';
import 'package:memory_gifts/features/notifications/domain/entities/notification_permission.dart';
import 'package:memory_gifts/features/notifications/domain/repository/notification_repository.dart';

class FirebaseNotificationRepository extends NotificationRepository {
  FirebaseNotificationRepository()
    : this.using(
        messaging: FirebaseMessaging.instance,
        firestore: FirebaseFirestore.instance,
      );

  FirebaseNotificationRepository.using({
    required FirebaseMessaging messaging,
    required FirebaseFirestore firestore,
  }) : _messaging = messaging,
       _firestore = firestore;

  final FirebaseMessaging _messaging;
  final FirebaseFirestore _firestore;

  static const Duration _registerTimeout = Duration(seconds: 20);
  static const Duration _unregisterTimeout = Duration(seconds: 5);

  @override
  TaskEither<Failure, NotificationPermission> requestPermission() =>
      _permission(_messaging.requestPermission);

  @override
  TaskEither<Failure, NotificationPermission> currentPermission() =>
      _permission(_messaging.getNotificationSettings);

  @override
  TaskEither<Failure, Unit> registerToken(String uid) => _updateTokens(
    uid: uid,
    timeout: _registerTimeout,
    event: _messaging.onRegistered,
    action: _messaging.register,
    change: (id) => FieldValue.arrayUnion([id]),
  );

  @override
  TaskEither<Failure, Unit> unregisterToken(String uid) =>
      currentPermission().flatMap(
        (permission) => switch (permission) {
          NotificationGranted() => _updateTokens(
            uid: uid,
            timeout: _unregisterTimeout,
            event: _messaging.onUnregistered,
            action: _messaging.unregister,
            change: (id) => FieldValue.arrayRemove([id]),
          ),
          NotificationDenied() => TaskEither.right(unit),
        },
      );

  TaskEither<Failure, NotificationPermission> _permission(
    Future<NotificationSettings> Function() settings,
  ) => TaskEither.tryCatch(
    () async => switch ((await settings()).authorizationStatus) {
      AuthorizationStatus.authorized ||
      AuthorizationStatus.provisional => const NotificationGranted(),
      AuthorizationStatus.denied ||
      AuthorizationStatus.deniedPermanently ||
      AuthorizationStatus.notDetermined => const NotificationDenied(),
    },
    (error, _) => mapError(error),
  );

  TaskEither<Failure, Unit> _updateTokens({
    required String uid,
    required Duration timeout,
    required Stream<String> event,
    required Future<void> Function() action,
    required FieldValue Function(String installationId) change,
  }) => TaskEither.tryCatch(
    () => () async {
      final installationId = event.first;
      await action();
      final id = await installationId;
      await _firestore.collection('users').doc(uid).update({
        'fcmTokens': change(id),
      });
      return unit;
    }().timeout(timeout),
    (error, _) => mapError(error),
  );
}
