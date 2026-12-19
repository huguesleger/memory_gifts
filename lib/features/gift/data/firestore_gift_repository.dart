import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_mapper.dart';
import 'package:memory_gifts/features/gift/data/gift_mapper.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';
import 'package:memory_gifts/features/gift/domain/repository/gift_repository.dart';

class FirestoreGiftRepository implements GiftRepository {
  FirestoreGiftRepository() : this.using(FirebaseFirestore.instance);

  FirestoreGiftRepository.using(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Stream<Either<Failure, List<Gift>>> watchVisibleGifts(String uid) =>
      _watch('gifts', uid, giftFromJson);

  @override
  Stream<Either<Failure, List<Reservation>>> watchVisibleReservations(
    String uid,
  ) => _watch('reservations', uid, reservationFromJson);

  @override
  TaskEither<Failure, Unit> reserve({
    required Gift gift,
    required String uid,
  }) => TaskEither.tryCatch(
    () => _firestore.collection('reservations').doc(gift.id).set({
      'status': 'reserved',
      'reservedBy': uid,
      'reservedAt': FieldValue.serverTimestamp(),
      'readerIds': gift.readerIds
          .where((id) => id != gift.recipientId)
          .toList(),
    }),
    (error, _) => switch (mapError(error)) {
      PermissionFailure() => const GiftAlreadyReservedFailure(),
      final Failure failure => failure,
    },
  ).map((_) => unit);

  @override
  TaskEither<Failure, Unit> cancelReservation(String giftId) =>
      TaskEither.tryCatch(
        () => _firestore.collection('reservations').doc(giftId).delete(),
        (error, _) => mapError(error),
      ).map((_) => unit);

  Stream<Either<Failure, List<T>>> _watch<T>(
    String collection,
    String uid,
    T Function(String id, Map<String, dynamic> json) fromJson,
  ) => _firestore
      .collection(collection)
      .where('readerIds', arrayContains: uid)
      .snapshots()
      .map<Either<Failure, List<T>>>(
        (snapshot) => Right(
          snapshot.docs.map((doc) => fromJson(doc.id, doc.data())).toList(),
        ),
      )
      .transform(
        StreamTransformer.fromHandlers(
          handleError: (error, _, sink) => sink.add(Left(mapError(error))),
        ),
      );
}
