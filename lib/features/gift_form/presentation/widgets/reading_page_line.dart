import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class ReadingPageLine extends StatelessWidget {
  const ReadingPageLine({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.m - 4),
    child: Row(
      children: [
        const SizedBox.square(
          dimension: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: AppColors.violet300,
            backgroundColor: AppColors.violet100,
          ),
        ),
        const SizedBox(width: AppSpacing.m - 4),
        Text(
          t.giftForm.readingPage,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.violet700,
          ),
        ),
      ],
    ),
  );
}
