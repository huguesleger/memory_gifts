import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/setup/setup_header_mode.dart';
import 'package:memory_gifts/core/widgets/setup/setup_intro.dart';
import 'package:memory_gifts/core/widgets/setup/setup_note.dart';
import 'package:memory_gifts/core/widgets/setup/setup_step_header.dart';
import 'package:memory_gifts/features/group_setup/presentation/choice/widgets/group_choice_cards.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';

class GroupChoiceScreen extends StatelessWidget {
  const GroupChoiceScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: ListView(
        padding: AppSpacing.paddingAll,
        children: [
          SetupStepHeader(
            step: 2,
            total: 3,
            mode: SetupHeaderSkip(
              label: t.groupSetup.step,
              onSkip: Some(context.read<SessionCubit>().skipGroupSetup),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          SetupIntro(
            title: t.groupSetup.choice.title,
            subtitle: TextSpan(text: t.groupSetup.choice.subtitle),
          ),
          const SizedBox(height: AppSpacing.xl),
          const GroupChoiceCards(),
          const SizedBox(height: AppSpacing.l),
          SetupNote(icon: LucideIcons.info, text: t.groupSetup.choice.note),
        ],
      ),
    ),
  );
}
