import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/logo/app_logo.dart';

class WelcomeHeader extends StatelessWidget {
  const WelcomeHeader({super.key});

  @override
  Widget build(BuildContext context) => Column(
        children: [
          const AppLogo(color: AppColors.white, size: 24),
          const SizedBox(height: AppSpacing.xl),
          Text(
            t.welcome.hello,
            style: GoogleFonts.outfit(
              fontSize: 84,
              fontWeight: FontWeight.w700,
              color: AppColors.white,
              height: 1,
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          Text(
            t.welcome.tagline,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 16, color: AppColors.white),
          ),
        ],
      );
}
