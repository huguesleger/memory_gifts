import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';

abstract class GroupRepository {
  static const int codeLength = 6;
  static const int nameMaxLength = 30;

  Stream<Either<Failure, Option<FamilyGroup>>> watchGroup(String groupId);

  TaskEither<Failure, String> createGroup(String name);

  TaskEither<Failure, String> previewGroup(String code);

  TaskEither<Failure, String> joinGroup(String code);

  TaskEither<Failure, Unit> renameGroup({
    required String groupId,
    required String name,
  });

  TaskEither<Failure, Unit> regenerateCode(String groupId);

  TaskEither<Failure, Unit> removeMember({
    required String groupId,
    required String memberId,
  });

  TaskEither<Failure, Unit> promoteMember({
    required String groupId,
    required String memberId,
  });
}
