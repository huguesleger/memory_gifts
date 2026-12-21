import 'dart:async';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_mapper.dart';
import 'package:memory_gifts/features/child/data/child_mapper.dart';
import 'package:memory_gifts/features/child/domain/entities/child_draft.dart';
import 'package:memory_gifts/features/child/domain/entities/child_profile.dart';
import 'package:memory_gifts/features/child/domain/repository/child_repository.dart';

class FirestoreChildRepository implements ChildRepository {
  FirestoreChildRepository()
    : this.using(
        firestore: FirebaseFirestore.instance,
        storage: FirebaseStorage.instance,
      );

  FirestoreChildRepository.using({
    required FirebaseFirestore firestore,
    required FirebaseStorage storage,
  }) : _firestore = firestore,
       _storage = storage;

  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;

  CollectionReference<Map<String, dynamic>> get _children =>
      _firestore.collection('children');

  @override
  Stream<Either<Failure, List<ChildProfile>>> watchChildrenOf(String uid) =>
      _children
          .where('parentIds', arrayContains: uid)
          .snapshots()
          .map<Either<Failure, List<ChildProfile>>>(
            (snapshot) => Right(
              snapshot.docs
                  .map((doc) => childFromJson(doc.id, doc.data()))
                  .toList(),
            ),
          )
          .transform(
            StreamTransformer.fromHandlers(
              handleError: (error, _, sink) => sink.add(Left(mapError(error))),
            ),
          );

  @override
  TaskEither<Failure, String> createChild(ChildDraft draft) =>
      TaskEither<Failure, String>.tryCatch(
        () async {
          final ref = _children.doc();
          await ref.set({
            ...childDraftToJson(draft),
            'createdAt': FieldValue.serverTimestamp(),
          });
          return ref.id;
        },
        (error, _) => mapError(error),
      ).flatMap((childId) => _savePhoto(childId, draft).map((_) => childId));

  @override
  TaskEither<Failure, Unit> updateChild({
    required String childId,
    required ChildDraft draft,
  }) => TaskEither<Failure, Unit>.tryCatch(() async {
    await _children.doc(childId).update(childDraftToJson(draft));
    return unit;
  }, (error, _) => mapError(error)).flatMap((_) => _savePhoto(childId, draft));

  @override
  TaskEither<Failure, Unit> deleteChild(String childId) =>
      TaskEither.tryCatch(() async {
        await _children.doc(childId).delete();
        return unit;
      }, (error, _) => mapError(error));

  TaskEither<Failure, Unit> _savePhoto(String childId, ChildDraft draft) =>
      draft.photo
          .match(
            () => TaskEither<Failure, Option<String>>.right(draft.keptPhotoUrl),
            (bytes) => _upload(childId, bytes).map(Some.new),
          )
          .flatMap(
            (url) => TaskEither.tryCatch(() async {
              await _children.doc(childId).update({
                'photoUrl': url.match(() => FieldValue.delete(), (u) => u),
              });
              return unit;
            }, (error, _) => mapError(error)),
          );

  TaskEither<Failure, String> _upload(String childId, Uint8List bytes) =>
      TaskEither.tryCatch(() async {
        final ref = _storage.ref('children/$childId/photo.jpg');
        await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
        return ref.getDownloadURL();
      }, (error, _) => mapError(error));
}
