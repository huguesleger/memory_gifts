import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/logo/app_logo.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(
      AppSpacing.s,
      AppSpacing.xs,
      AppSpacing.s,
      AppSpacing.l,
    ),
    child: Column(
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: BackButton(color: AppColors.white),
        ),
        const AppLogo(tone: LogoWhite(), height: 56),
        const SizedBox(height: AppSpacing.l),
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.outfit(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
          ),
        ),
        const SizedBox(height: AppSpacing.s),
        Padding(
          padding: AppSpacing.paddingHorizontal,
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 15,
              color: AppColors.white.withValues(alpha: 0.85),
            ),
          ),
        ),
      ],
    ),
  );
}
