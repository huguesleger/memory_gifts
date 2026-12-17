import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class BirthdayReminderNote extends StatelessWidget {
  const BirthdayReminderNote({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.m),
    decoration: BoxDecoration(
      color: AppColors.violet100,
      borderRadius: AppRadius.fieldBorder,
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.notifications_none_rounded,
          size: 22,
          color: AppColors.violet700,
        ),
        const SizedBox(width: AppSpacing.m - 4),
        Expanded(
          child: Text(
            t.profileSetup.reminder,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.violet700,
              height: 1.45,
            ),
          ),
        ),
      ],
    ),
  );
}
