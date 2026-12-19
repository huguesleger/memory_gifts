import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_mapper.dart';
import 'package:memory_gifts/features/notifications/data/notification_mapper.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';
import 'package:memory_gifts/features/notifications/domain/repository/inbox_repository.dart';

class FirestoreInboxRepository extends InboxRepository {
  FirestoreInboxRepository() : this.using(FirebaseFirestore.instance);

  FirestoreInboxRepository.using(this._firestore);

  final FirebaseFirestore _firestore;

  static const int _limit = 100;

  CollectionReference<Map<String, dynamic>> _inbox(String uid) =>
      _firestore.collection('users').doc(uid).collection('notifications');

  @override
  Stream<Either<Failure, List<AppNotification>>> watchInbox(String uid) =>
      _inbox(uid)
          .orderBy('createdAt', descending: true)
          .limit(_limit)
          .snapshots()
          .map<Either<Failure, List<AppNotification>>>(
            (snapshot) => Right(
              snapshot.docs
                  .expand(
                    (doc) => notificationFrom(
                      doc,
                    ).match(() => const <AppNotification>[], (n) => [n]),
                  )
                  .toList(),
            ),
          )
          .transform(
            StreamTransformer.fromHandlers(
              handleError: (error, _, sink) => sink.add(Left(mapError(error))),
            ),
          );

  @override
  TaskEither<Failure, Unit> markRead(String uid, List<String> ids) =>
      TaskEither.tryCatch(() async {
        await ids
            .fold(
              _firestore.batch(),
              (batch, id) => batch..update(_inbox(uid).doc(id), {'read': true}),
            )
            .commit();
        return unit;
      }, (error, _) => mapError(error));
}
