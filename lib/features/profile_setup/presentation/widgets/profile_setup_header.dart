import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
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
        label: t.profileSetup.step,
        onSkip: state.isSubmitting
            ? const None()
            : Some(context.read<ProfileSetupCubit>().skip),
      ),
      const SizedBox(height: AppSpacing.xl),
      Text(
        state.displayName.isEmpty
            ? t.profileSetup.titleAnonymous
            : t.profileSetup.title(name: state.displayName),
        style: GoogleFonts.outfit(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
          height: 1.15,
        ),
      ),
      const SizedBox(height: AppSpacing.m),
      Text(
        t.profileSetup.subtitle,
        style: GoogleFonts.inter(
          fontSize: 16,
          color: AppColors.ink2,
          height: 1.45,
        ),
      ),
    ],
  );
}
