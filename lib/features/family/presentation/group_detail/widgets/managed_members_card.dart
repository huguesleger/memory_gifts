import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_cubit.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_state.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/member_sheet.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/members_card.dart';

class ManagedMembersCard extends StatelessWidget {
  const ManagedMembersCard({
    super.key,
    required this.state,
    required this.uid,
    required this.isAdmin,
  });

  final GroupDetailLoaded state;
  final String uid;
  final bool isAdmin;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GroupDetailCubit>();
    final group = state.group;
    return MembersCard(
      group: group,
      people: state.people,
      uid: uid,
      onManage: isAdmin && !state.isBusy
          ? Some(
              (member) => showMemberSheet(
                context,
                member: member,
                isAdmin: group.adminIds.contains(member.id),
                onPromote: () => cubit.promote(member),
                onRemove: () => cubit.remove(member),
              ),
            )
          : const None(),
    );
  }
}
