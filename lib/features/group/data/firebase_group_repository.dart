import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_mapper.dart';
import 'package:memory_gifts/core/firebase/cloud_function.dart';
import 'package:memory_gifts/features/group/data/family_group_mapper.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';

class FirebaseGroupRepository implements GroupRepository {
  FirebaseGroupRepository() : this.using(FirebaseFirestore.instance);

  FirebaseGroupRepository.using(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Stream<Either<Failure, Option<FamilyGroup>>> watchGroup(String groupId) =>
      _firestore
          .collection('groups')
          .doc(groupId)
          .snapshots()
          .map<Either<Failure, Option<FamilyGroup>>>(
            (snap) => Right(
              Option.fromNullable(
                snap.data(),
              ).map((json) => familyGroupFromJson(snap.id, json)),
            ),
          )
          .transform(
            StreamTransformer.fromHandlers(
              handleError: (error, _, sink) => sink.add(Left(mapError(error))),
            ),
          );

  @override
  TaskEither<Failure, String> createGroup(String name) =>
      _callForString('createGroup', {'name': name}, 'groupId');

  @override
  TaskEither<Failure, String> previewGroup(String code) =>
      _callForString('previewGroup', {'code': code}, 'name');

  @override
  TaskEither<Failure, String> joinGroup(String code) =>
      _callForString('joinGroup', {'code': code}, 'groupId');

  @override
  TaskEither<Failure, Unit> renameGroup({
    required String groupId,
    required String name,
  }) => TaskEither.tryCatch(() async {
    await _firestore.collection('groups').doc(groupId).update({'name': name});
    return unit;
  }, (error, _) => mapError(error));

  @override
  TaskEither<Failure, Unit> regenerateCode(String groupId) =>
      CloudFunction.call('regenerateGroupCode', {
        'groupId': groupId,
      }).map((_) => unit);

  @override
  TaskEither<Failure, Unit> removeMember({
    required String groupId,
    required String memberId,
  }) => CloudFunction.call('removeGroupMember', {
    'groupId': groupId,
    'memberId': memberId,
  }).map((_) => unit);

  @override
  TaskEither<Failure, Unit> promoteMember({
    required String groupId,
    required String memberId,
  }) => CloudFunction.call('promoteGroupMember', {
    'groupId': groupId,
    'memberId': memberId,
  }).map((_) => unit);

  TaskEither<Failure, String> _callForString(
    String function,
    Map<String, dynamic> data,
    String key,
  ) => CloudFunction.call(function, data).flatMap(
    (result) => TaskEither.fromOption(
      readString(result, key),
      () => ServerFailure('$function: missing $key'),
    ),
  );
}
