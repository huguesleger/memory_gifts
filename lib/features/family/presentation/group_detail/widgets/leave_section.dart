import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_cubit.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/cubit/group_detail_state.dart';
import 'package:memory_gifts/features/family/presentation/group_detail/widgets/leave_sheet.dart';

class LeaveSection extends StatelessWidget {
  const LeaveSection({super.key, required this.state, required this.uid});

  final GroupDetailLoaded state;
  final String uid;

  @override
  Widget build(BuildContext context) {
    final group = state.group;
    final isSoleAdmin =
        group.isAdmin(uid) &&
        group.adminIds.length == 1 &&
        group.memberIds.length > 1;
    final Option<String> note = isSoleAdmin
        ? Some(t.family.group.soleAdmin)
        : group.memberIds.length == 1
        ? Some(t.family.group.lastMember)
        : const None();
    return Column(
      children: [
        AppButton.outlineDanger(
          label: t.family.group.leave,
          icon: const Some(Icon(LucideIcons.logOut, size: 20)),
          isLoading: state.isLeaving,
          onPressed: isSoleAdmin || state.isBusy
              ? const None()
              : Some(
                  () => showLeaveSheet(
                    context,
                    groupName: group.name,
                    onConfirm: context.read<GroupDetailCubit>().leave,
                  ),
                ),
        ),
        ...note.match(
          () => const <Widget>[],
          (text) => [
            const SizedBox(height: AppSpacing.m - 4),
            Text(
              text,
              textAlign: TextAlign.center,
              style: AppTypo.body.copyWith(fontSize: 14, height: 1.4),
            ),
          ],
        ),
      ],
    );
  }
}
