import 'dart:async';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_mapper.dart';
import 'package:memory_gifts/features/profile/data/app_user_mapper.dart';
import 'package:memory_gifts/features/profile/data/useful_info_mapper.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/profile/domain/entities/notification_setting.dart';
import 'package:memory_gifts/features/profile/domain/entities/profile_draft.dart';
import 'package:memory_gifts/features/profile/domain/entities/profile_update.dart';
import 'package:memory_gifts/features/profile/domain/repository/profile_repository.dart';

class FirestoreProfileRepository implements ProfileRepository {
  FirestoreProfileRepository()
    : this.using(
        firestore: FirebaseFirestore.instance,
        storage: FirebaseStorage.instance,
      );

  FirestoreProfileRepository.using({
    required FirebaseFirestore firestore,
    required FirebaseStorage storage,
  }) : _firestore = firestore,
       _storage = storage;

  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;

  DocumentReference<Map<String, dynamic>> _userRef(String uid) =>
      _firestore.collection('users').doc(uid);

  @override
  Stream<Either<Failure, Option<AppUser>>> watchProfile(String uid) =>
      _userRef(uid)
          .snapshots()
          .map<Either<Failure, Option<AppUser>>>(
            (snap) => Right(
              Option.fromNullable(
                snap.data(),
              ).map((json) => appUserFromJson(uid, json)),
            ),
          )
          .transform(
            StreamTransformer.fromHandlers(
              handleError: (error, _, sink) => sink.add(Left(mapError(error))),
            ),
          );

  @override
  TaskEither<Failure, Unit> createProfile(ProfileDraft draft) =>
      _uploadAvatar(draft.uid, draft.photo).flatMap(
        (photoUrl) => TaskEither.tryCatch(() async {
          await _userRef(draft.uid).set({
            'displayName': draft.displayName,
            ...photoUrl.match(() => {}, (url) => {'photoUrl': url}),
            ...draft.birthday.match(
              () => {},
              (birthday) => {'birthday': birthdayToJson(birthday)},
            ),
            'groupIds': <String>[],
            'fcmTokens': <String>[],
            'remindersEnabled': true,
            'createdAt': FieldValue.serverTimestamp(),
          });
          return unit;
        }, (error, _) => mapError(error)),
      );

  @override
  TaskEither<Failure, Unit> updateProfile(ProfileUpdate update) =>
      _photoField(update.uid, update.photo).flatMap(
        (photo) => TaskEither.tryCatch(() async {
          await _userRef(update.uid).update({
            'displayName': update.displayName,
            'birthday': update.birthday.match(
              FieldValue.delete,
              birthdayToJson,
            ),
            'usefulInfo': usefulInfoToJson(update.usefulInfo),
            ...photo,
          });
          return unit;
        }, (error, _) => mapError(error)),
      );

  TaskEither<Failure, Map<String, Object>> _photoField(
    String uid,
    PhotoChange change,
  ) => switch (change) {
    KeepPhoto() => TaskEither.right(const {}),
    NewPhoto(:final bytes) => _uploadAvatar(
      uid,
      Some(bytes),
    ).map((url) => url.match(() => const {}, (value) => {'photoUrl': value})),
    RemovePhoto() => TaskEither.tryCatch(() async {
      await _storage
          .ref('users/$uid/avatar.jpg')
          .delete()
          .catchError((Object _) {});
      return {'photoUrl': FieldValue.delete()};
    }, (error, _) => mapError(error)),
  };

  @override
  TaskEither<Failure, Unit> updateNotification({
    required String uid,
    required NotificationSetting setting,
    required bool enabled,
  }) => TaskEither.tryCatch(() async {
    await _userRef(uid).update({
      switch (setting) {
        ReminderSetting() => 'remindersEnabled',
        ReservationSetting() => 'reservationAlertsEnabled',
        NewMemberSetting() => 'newMemberAlertsEnabled',
      }: enabled,
    });
    return unit;
  }, (error, _) => mapError(error));

  TaskEither<Failure, Option<String>> _uploadAvatar(
    String uid,
    Option<Uint8List> photo,
  ) => photo.match(
    () => TaskEither.right(const None()),
    (bytes) => TaskEither.tryCatch(() async {
      final ref = _storage.ref('users/$uid/avatar.jpg');
      await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
      return Some(await ref.getDownloadURL());
    }, (error, _) => mapError(error)),
  );
}
