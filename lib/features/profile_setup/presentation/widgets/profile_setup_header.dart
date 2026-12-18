import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/setup/setup_header_mode.dart';
import 'package:memory_gifts/core/widgets/setup/setup_intro.dart';
import 'package:memory_gifts/core/widgets/setup/setup_step_header.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_cubit.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_state.dart';

class ProfileSetupHeader extends StatelessWidget {
  const ProfileSetupHeader({super.key, required this.state});

  final ProfileSetupState state;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SetupStepHeader(
        step: 1,
        total: 3,
        mode: SetupHeaderSkip(
          label: t.profileSetup.step,
          onSkip: state.isSubmitting
              ? const None()
              : Some(context.read<ProfileSetupCubit>().skip),
        ),
      ),
      const SizedBox(height: AppSpacing.xl),
      SetupIntro(
        title: state.displayName.isEmpty
            ? t.profileSetup.titleAnonymous
            : t.profileSetup.title(name: state.displayName),
        subtitle: TextSpan(text: t.profileSetup.subtitle),
      ),
    ],
  );
}
