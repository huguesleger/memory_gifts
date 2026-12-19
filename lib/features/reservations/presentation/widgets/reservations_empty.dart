import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/shell_cubit.dart';

class ReservationsEmpty extends StatelessWidget {
  const ReservationsEmpty({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l + 4),
    child: Column(
      children: [
        Image.asset(
          'assets/illustrations/onboarding_no_duplicate.png',
          height: 300,
        ),
        const SizedBox(height: AppSpacing.l),
        Text(
          t.reservations.emptyTitle,
          textAlign: TextAlign.center,
          style: GoogleFonts.outfit(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: AppSpacing.s + 2),
        Text(
          t.reservations.emptyBody,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 16,
            height: 1.5,
            color: AppColors.ink2,
          ),
        ),
        const SizedBox(height: AppSpacing.l),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
          child: AppButton.tonal(
            label: t.reservations.emptyAction,
            onPressed: Some(
              () => context.read<ShellCubit>().select(const HomeTab()),
            ),
          ),
        ),
      ],
    ),
  );
}
