import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/setup/setup_header_mode.dart';
import 'package:memory_gifts/core/widgets/setup/setup_step_header.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/cubit/group_ready_state.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/widgets/group_ready_actions.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/widgets/group_ready_content.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/widgets/success_badge.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';

class GroupReadyScreen extends StatelessWidget {
  const GroupReadyScreen({super.key, required this.user, required this.state});

  final AppUser user;
  final GroupReadyState state;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: AppSpacing.paddingAll,
              children: [
                SetupStepHeader(
                  step: 2,
                  total: 3,
                  mode: SetupHeaderSkip(
                    label: t.groupSetup.step,
                    onSkip: Some(context.read<SessionCubit>().finishGroupSetup),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                const SuccessBadge(),
                const SizedBox(height: AppSpacing.l),
                GroupReadyContent(uid: user.uid, state: state),
              ],
            ),
          ),
          Padding(
            padding: AppSpacing.paddingAll,
            child: GroupReadyActions(state: state),
          ),
        ],
      ),
    ),
  );
}
