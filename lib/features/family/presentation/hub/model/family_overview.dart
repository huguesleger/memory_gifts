import 'package:equatable/equatable.dart';
import 'package:memory_gifts/features/child/domain/entities/child_profile.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class GroupSummary extends Equatable {
  const GroupSummary({required this.group, required this.members});

  final FamilyGroup group;
  final List<Person> members;

  int get count => group.memberIds.length + group.childIds.length;

  @override
  List<Object?> get props => [group, members];
}

class ChildSummary extends Equatable {
  const ChildSummary({required this.child, required this.otherParents});

  final ChildProfile child;
  final List<Person> otherParents;

  @override
  List<Object?> get props => [child, otherParents];
}

class FamilyOverview extends Equatable {
  const FamilyOverview({
    required this.groups,
    required this.children,
    required this.adults,
  });

  final List<GroupSummary> groups;
  final List<ChildSummary> children;
  final List<Person> adults;

  @override
  List<Object?> get props => [groups, children, adults];
}
