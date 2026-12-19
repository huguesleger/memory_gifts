import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/setup/setup_header_mode.dart';
import 'package:memory_gifts/core/widgets/setup/setup_intro.dart';
import 'package:memory_gifts/core/widgets/navigation/back_square_button.dart';
import 'package:memory_gifts/core/widgets/setup/setup_step_header.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/cubit/join_group_cubit.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/cubit/join_group_state.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/widgets/group_code_input.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/widgets/group_preview_card.dart';

class JoinGroupScreen extends StatelessWidget {
  const JoinGroupScreen({
    super.key,
    required this.state,
    required this.isOnboarding,
  });

  final bool isOnboarding;

  final JoinGroupState state;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: AppSpacing.paddingAll,
              children: [
                isOnboarding
                    ? const SetupStepHeader(
                        step: 2,
                        total: 3,
                        mode: SetupHeaderBack(),
                      )
                    : const Align(
                        alignment: Alignment.centerLeft,
                        child: BackSquareButton(),
                      ),
                const SizedBox(height: AppSpacing.xl),
                SetupIntro(
                  title: t.groupSetup.join.title,
                  subtitle: TextSpan(text: t.groupSetup.join.subtitle),
                ),
                const SizedBox(height: AppSpacing.xl),
                GroupCodeInput(
                  onChanged: context.read<JoinGroupCubit>().updateCode,
                ),
                const SizedBox(height: AppSpacing.l),
                GroupPreviewCard(preview: state.preview),
              ],
            ),
          ),
          Padding(
            padding: AppSpacing.paddingAll,
            child: AppButton.primary(
              label: t.groupSetup.join.submit,
              isLoading: state.isSubmitting,
              onPressed: state.canSubmit
                  ? Some(context.read<JoinGroupCubit>().submit)
                  : const None(),
            ),
          ),
        ],
      ),
    ),
  );
}
