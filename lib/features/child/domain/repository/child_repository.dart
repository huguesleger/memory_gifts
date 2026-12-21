import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/child/domain/entities/child_draft.dart';
import 'package:memory_gifts/features/child/domain/entities/child_profile.dart';

abstract class ChildRepository {
  Stream<Either<Failure, List<ChildProfile>>> watchChildrenOf(String uid);

  TaskEither<Failure, String> createChild(ChildDraft draft);

  TaskEither<Failure, Unit> updateChild({
    required String childId,
    required ChildDraft draft,
  });

  TaskEither<Failure, Unit> deleteChild(String childId);
}
