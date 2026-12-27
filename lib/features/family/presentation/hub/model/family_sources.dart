import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/child/domain/entities/child_profile.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/model/group_members.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_overview.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

List<T> _list<T>(Option<T> option) =>
    option.match(() => const [], (value) => [value]);

class FamilySources {
  const FamilySources({
    this.groups = const {},
    this.people = const None(),
    this.children = const None(),
  });

  final Map<String, Option<FamilyGroup>> groups;
  final Option<List<Person>> people;
  final Option<List<ChildProfile>> children;

  FamilySources withGroup(String id, Option<FamilyGroup> group) =>
      FamilySources(
        groups: {...groups, id: group},
        people: people,
        children: children,
      );

  FamilySources withPeople(List<Person> value) =>
      FamilySources(groups: groups, people: Some(value), children: children);

  FamilySources withChildren(List<ChildProfile> value) =>
      FamilySources(groups: groups, people: people, children: Some(value));

  String membershipKey() => ([
    for (final group in groups.values.expand(_list)) ...[
      group.id,
      ...group.memberIds,
      ...group.childIds,
    ],
  ]..sort()).join(',');

  Option<FamilyOverview> overview({
    required String uid,
    required List<String> groupIds,
  }) => Option.Do(($) {
    final everyone = $(people);
    final kids = $(children);
    final loaded = groupIds.every(groups.containsKey);
    $(loaded ? const Some(unit) : const None());
    List<Person> resolve(Iterable<String> ids) => [
      for (final id in ids)
        ...everyone.where((person) => person.id == id).take(1),
    ];
    return FamilyOverview(
      groups: [
        for (final group in groupIds.expand(
          (id) => _list(Option.fromNullable(groups[id]).flatMap(identity)),
        ))
          GroupSummary(
            group: group,
            members: orderedMembers(group: group, people: everyone, uid: uid),
          ),
      ],
      children: [
        for (final child in kids)
          ChildSummary(
            child: child,
            otherParents: resolve(child.parentIds.where((id) => id != uid)),
          ),
      ],
      adults: everyone
          .where((person) => !person.isChild && person.id != uid)
          .toList(),
    );
  });
}
