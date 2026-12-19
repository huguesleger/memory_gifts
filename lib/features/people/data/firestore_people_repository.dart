import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_mapper.dart';
import 'package:memory_gifts/features/group/data/family_group_mapper.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/people/data/person_mapper.dart';
import 'package:memory_gifts/features/people/domain/entities/circle.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/people/domain/repository/people_repository.dart';

class FirestorePeopleRepository implements PeopleRepository {
  FirestorePeopleRepository() : this.using(FirebaseFirestore.instance);

  FirestorePeopleRepository.using(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  TaskEither<Failure, List<Person>> loadPeople(List<String> groupIds) =>
      loadCircle(groupIds).map((circle) => circle.people);

  @override
  TaskEither<Failure, Circle> loadCircle(List<String> groupIds) =>
      TaskEither.tryCatch(() async {
        final groups = await _documents('groups', groupIds.toSet());
        final families = groups.entries
            .map((entry) => familyGroupFromJson(entry.key, entry.value))
            .toList();
        List<String> namesOf(String id) => families
            .where((g) => g.memberIds.contains(id) || g.childIds.contains(id))
            .map((g) => g.name)
            .toList();
        final adults = await _people(
          'users',
          families.expand((group) => group.memberIds).toSet(),
          const AdultPerson(),
          namesOf,
        );
        final children = await _people(
          'children',
          families.expand((FamilyGroup group) => group.childIds).toSet(),
          const ChildPerson(),
          namesOf,
        );
        return Circle(groups: families, people: [...adults, ...children]);
      }, (error, _) => mapError(error));

  Future<List<Person>> _people(
    String collection,
    Set<String> ids,
    PersonKind kind,
    List<String> Function(String id) groupNames,
  ) async => (await _documents(collection, ids)).entries
      .map(
        (entry) =>
            personFromJson(entry.key, kind, entry.value, groupNames(entry.key)),
      )
      .toList();

  Future<Map<String, Map<String, dynamic>>> _documents(
    String collection,
    Set<String> ids,
  ) async {
    final snapshots = await Future.wait(
      ids.map((id) => _firestore.collection(collection).doc(id).get()),
    );
    return {
      for (final snapshot in snapshots)
        ...Option.fromNullable(
          snapshot.data(),
        ).match(() => const {}, (data) => {snapshot.id: data}),
    };
  }
}
