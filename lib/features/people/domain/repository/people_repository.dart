import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/people/domain/entities/circle.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

abstract class PeopleRepository {
  TaskEither<Failure, Circle> loadCircle(List<String> groupIds);

  TaskEither<Failure, List<Person>> loadPeople(List<String> groupIds);
}
