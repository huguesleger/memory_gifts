import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/skeleton/app_skeletonizer.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_cubit.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_state.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/group_code_panel.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/group_detail_header.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/leave_section.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/managed_members_card.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/rename_sheet.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/section_title.dart';
import 'package:memory_gifts/features/family/presentation/widgets/family_texts.dart';
import 'package:memory_gifts/features/family/presentation/widgets/screen_title.dart';

class GroupDetailScreen extends StatelessWidget {
  const GroupDetailScreen({
    super.key,
    required this.state,
    required this.uid,
    this.isLoading = false,
  });

  final GroupDetailLoaded state;
  final String uid;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GroupDetailCubit>();
    final group = state.group;
    final isAdmin = group.isAdmin(uid);
    final members = membersLabel(
      group.memberIds.length + group.childIds.length,
    );
    Option<VoidCallback> whenAdmin(VoidCallback action) =>
        isAdmin && !state.isBusy ? Some(action) : const None();
    return Scaffold(
      backgroundColor: AppColors.violet50,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            20,
            AppSpacing.s,
            20,
            AppSpacing.xl,
          ),
          children: [
            GroupDetailHeader(
              onRename: whenAdmin(
                () => showRenameSheet(
                  context,
                  current: group.name,
                  onSave: cubit.rename,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            AppSkeletonizer(
              enabled: isLoading,
              child: ScreenTitle(
                title: group.name,
                subtitle: Some(
                  isAdmin
                      ? t.family.group.youAreAdmin(members: members)
                      : members,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            AppSkeletonizer(
              enabled: isLoading,
              child: GroupCodePanel(
                group: group,
                onRegenerate: whenAdmin(cubit.regenerateCode),
              ),
            ),
            SectionTitle(title: t.family.group.membersTitle),
            AppSkeletonizer(
              enabled: isLoading,
              child: ManagedMembersCard(
                state: state,
                uid: uid,
                isAdmin: isAdmin,
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            IgnorePointer(
              ignoring: isLoading,
              child: LeaveSection(state: state, uid: uid),
            ),
          ],
        ),
      ),
    );
  }
}
