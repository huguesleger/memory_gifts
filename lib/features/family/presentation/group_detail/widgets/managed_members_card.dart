import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_cubit.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_state.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/member_sheet.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/members_card.dart';
import 'package:memory_gifts/features/person/presentation/person_page_route.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class ManagedMembersCard extends StatelessWidget {
  const ManagedMembersCard({
    super.key,
    required this.state,
    required this.user,
  });

  final GroupDetailLoaded state;
  final AppUser user;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GroupDetailCubit>();
    final group = state.group;
    return MembersCard(
      state: state,
      uid: user.uid,
      onOpen: (member) =>
          pushPage(context, PersonPageRoute(person: member, user: user)),
      onManage: group.isAdmin(user.uid) && !state.isBusy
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
