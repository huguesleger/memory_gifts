import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/model/group_members.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/member_row.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class MembersCard extends StatelessWidget {
  const MembersCard({
    super.key,
    required this.group,
    required this.people,
    required this.uid,
    required this.onManage,
  });

  final FamilyGroup group;
  final List<Person> people;
  final String uid;
  final Option<ValueChanged<Person>> onManage;

  @override
  Widget build(BuildContext context) => CheckListCard(
    rows: [
      for (final (index, member) in orderedMembers(
        group: group,
        people: people,
        uid: uid,
      ).indexed)
        MemberRow(
          member: member,
          index: index,
          details: memberDetails(member: member, people: people, uid: uid),
          isMe: member.id == uid,
          isAdmin: group.adminIds.contains(member.id),
          onTap: member.id == uid || member.isChild
              ? const None()
              : onManage.map(
                  (manage) =>
                      () => manage(member),
                ),
        ),
    ],
  );
}
