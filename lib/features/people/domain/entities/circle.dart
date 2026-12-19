import 'package:equatable/equatable.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class Circle extends Equatable {
  const Circle({required this.groups, required this.people});

  final List<FamilyGroup> groups;
  final List<Person> people;

  List<FamilyGroup> groupsOf(String personId) => groups
      .where(
        (group) =>
            group.memberIds.contains(personId) ||
            group.childIds.contains(personId),
      )
      .toList();

  @override
  List<Object?> get props => [groups, people];
}
