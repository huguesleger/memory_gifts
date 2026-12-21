import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_cubit.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_state.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/model/group_members.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/leave_sheet.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/next_admin_sheet.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/list_row.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';

class ManageGroupCard extends StatelessWidget {
  const ManageGroupCard({super.key, required this.state, required this.uid});

  final GroupDetailLoaded state;
  final String uid;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GroupDetailCubit>();
    final group = state.group;
    final mustHandOver = mustChooseNextAdmin(group, uid);
    void whenIdle(VoidCallback action) => state.isBusy ? null : action();
    return CheckListCard(
      rows: [
        if (group.isAdmin(uid))
          ListRow(
            leading: const IconSquare(
              icon: LucideIcons.refreshCw,
              background: AppColors.violet100,
              foreground: AppColors.violet600,
            ),
            title: t.family.group.changeCode,
            subtitle: Some(t.family.group.changeCodeHint),
            onTap: () => whenIdle(cubit.regenerateCode),
          ),
        ListRow(
          leading: const IconSquare(
            icon: LucideIcons.logOut,
            background: AppColors.pinkLight,
            foreground: AppColors.error,
          ),
          title: t.family.group.leave,
          titleColor: AppColors.error,
          subtitle: Some(leaveHint(group, uid)),
          hasChevron: false,
          onTap: () => whenIdle(
            () => mustHandOver
                ? showNextAdminSheet(
                    context,
                    candidates: nextAdminCandidates(
                      group: group,
                      people: state.people,
                      uid: uid,
                    ),
                    onConfirm: cubit.handOverAndLeave,
                  )
                : showLeaveSheet(
                    context,
                    groupName: group.name,
                    onConfirm: cubit.leave,
                  ),
          ),
        ),
      ],
    );
  }
}
