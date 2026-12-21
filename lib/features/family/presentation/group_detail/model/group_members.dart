import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/model/member_counts.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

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

const int _soonDays = 7;

bool isBirthdaySoon(Birthday birthday, DateTime today) =>
    birthday.daysUntilNext(today) <= _soonDays;

String memberBirthdayLine(Birthday birthday, DateTime today) =>
    t.family.group.birthdayIn(
      date: birthdayDateLabel(birthday),
      when: switch (birthday.daysUntilNext(today)) {
        0 => t.family.group.today,
        1 => t.family.group.tomorrow,
        final days => t.family.group.inDays(n: days),
      },
    );

List<String> memberCountLabels(MemberCounts counts, {required bool isMe}) =>
    isMe
    ? [
        if (counts.wishes > 0)
          counts.wishes == 1
              ? t.family.group.wishesOne
              : t.family.group.wishesMany(n: counts.wishes),
      ]
    : [
        switch (counts.ideas) {
          0 => t.family.group.ideasNone,
          1 => t.family.group.ideasOne,
          final n => t.family.group.ideasMany(n: n),
        },
        if (counts.reserved > 0)
          counts.reserved == 1
              ? t.family.group.reservedOne
              : t.family.group.reservedMany(n: counts.reserved),
      ];

bool mustChooseNextAdmin(FamilyGroup group, String uid) =>
    group.isAdmin(uid) &&
    group.adminIds.length == 1 &&
    group.memberIds.length > 1;

String leaveHint(FamilyGroup group, String uid) =>
    mustChooseNextAdmin(group, uid)
    ? t.family.group.leaveHintAdmin
    : group.memberIds.length == 1
    ? t.family.group.leaveHintLast
    : t.family.group.leaveHint;

List<Person> nextAdminCandidates({
  required FamilyGroup group,
  required List<Person> people,
  required String uid,
}) => [
  for (final id in group.memberIds.where((id) => id != uid))
    ...people.where((person) => person.id == id).take(1),
];
