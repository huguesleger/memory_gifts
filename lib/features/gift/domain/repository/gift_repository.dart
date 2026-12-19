import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift_draft.dart';
import 'package:memory_gifts/features/gift/domain/entities/reservation.dart';

abstract class GiftRepository {
  Stream<Either<Failure, List<Gift>>> watchVisibleGifts(String uid);

  Stream<Either<Failure, List<Reservation>>> watchVisibleReservations(
    String uid,
  );

  TaskEither<Failure, Unit> reserve({required Gift gift, required String uid});

  TaskEither<Failure, Unit> cancelReservation(String giftId);

  TaskEither<Failure, Unit> createGift(GiftDraft draft);
}
