import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_state.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/model/group_members.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/model/member_counts.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/member_row.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class MembersCard extends StatelessWidget {
  const MembersCard({
    super.key,
    required this.state,
    required this.uid,
    required this.onOpen,
    required this.onManage,
  });

  final GroupDetailLoaded state;
  final String uid;
  final ValueChanged<Person> onOpen;
  final Option<ValueChanged<Person>> onManage;

  @override
  Widget build(BuildContext context) {
    final group = state.group;
    return CheckListCard(
      rows: [
        for (final (index, member) in orderedMembers(
          group: group,
          people: state.people,
          uid: uid,
        ).indexed)
          MemberRow(
            member: member,
            index: index,
            counts: memberCountLabels(
              MemberCounts.of(
                memberId: member.id,
                gifts: state.gifts,
                reservations: state.reservations,
              ),
              isMe: member.id == uid,
            ),
            isMe: member.id == uid,
            isAdmin: group.adminIds.contains(member.id),
            onTap: () => onOpen(member),
            onLongPress: member.id == uid || member.isChild
                ? const None()
                : onManage.map(
                    (manage) =>
                        () => manage(member),
                  ),
          ),
      ],
    );
  }
}
