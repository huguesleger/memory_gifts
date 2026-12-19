import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

List<Person> orderedMembers({
  required FamilyGroup group,
  required List<Person> people,
  required String uid,
}) {
  List<Person> pick(Iterable<String> ids) => [
    for (final id in ids) ...people.where((person) => person.id == id).take(1),
  ];
  return [
    ...pick(group.memberIds.where((id) => id == uid)),
    ...pick(group.memberIds.where((id) => id != uid)),
    ...pick(group.childIds),
  ];
}

String memberDetails({
  required Person member,
  required List<Person> people,
  required String uid,
}) {
  final parents = [
    for (final id in member.parentIds)
      ...id == uid
          ? [t.family.group.youLower]
          : people
                .where((person) => person.id == id)
                .take(1)
                .map((person) => person.displayName),
  ];
  return [
    ...member.birthday.match(
      () => const <String>[],
      (birthday) => [birthdayDateLabel(birthday)],
    ),
    if (member.isChild && parents.isNotEmpty)
      t.family.group.parents(names: parents.join(t.family.group.and)),
  ].join(' · ');
}
