import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_state.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/invite_panel.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/manage_group_card.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/managed_members_card.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/section_title.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class GroupDetailBody extends StatelessWidget {
  const GroupDetailBody({
    super.key,
    required this.state,
    required this.user,
    required this.isLoading,
  });

  final GroupDetailLoaded state;
  final AppUser user;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => Transform.translate(
    offset: const Offset(0, -AppRadius.hero),
    child: Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.page,
        AppSpacing.s,
        AppSpacing.page,
        0,
      ),
      decoration: const BoxDecoration(
        color: AppColors.violet50,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.hero),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionTitle(
            title: t.family.group.membersTitle,
            hint: Some(t.family.group.membersHint),
          ),
          AppSkeletonizer(
            enabled: isLoading,
            child: ManagedMembersCard(state: state, user: user),
          ),
          const SizedBox(height: AppSpacing.l),
          AppSkeletonizer(
            enabled: isLoading,
            child: InvitePanel(group: state.group),
          ),
          SectionTitle(title: t.family.group.manageTitle),
          IgnorePointer(
            ignoring: isLoading,
            child: ManageGroupCard(state: state, uid: user.uid),
          ),
        ],
      ),
    ),
  );
}
