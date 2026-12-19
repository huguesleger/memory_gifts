import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class WishesEmpty extends StatelessWidget {
  const WishesEmpty({super.key, required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l + 4),
    child: Column(
      children: [
        Image.asset('assets/illustrations/onboarding_idea.png', height: 320),
        const SizedBox(height: AppSpacing.l),
        Text(
          t.wishes.emptyTitle,
          textAlign: TextAlign.center,
          style: GoogleFonts.outfit(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: AppSpacing.s + 2),
        Text(
          t.wishes.emptyBody,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 16,
            height: 1.5,
            color: AppColors.ink2,
          ),
        ),
        const SizedBox(height: AppSpacing.l),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
          child: AppButton.primary(
            label: t.wishes.emptyAction,
            icon: const Some(Icon(LucideIcons.plus, size: 22)),
            onPressed: Some(onAdd),
          ),
        ),
      ],
    ),
  );
}
