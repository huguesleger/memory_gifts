import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class ReminderLine extends StatelessWidget {
  const ReminderLine({super.key});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Icon(LucideIcons.bell, size: 18, color: AppColors.ink2),
      const SizedBox(width: AppSpacing.s),
      Expanded(
        child: Text(
          t.myProfile.reminder,
          style: GoogleFonts.inter(fontSize: 14.5, color: AppColors.ink2),
        ),
      ),
    ],
  );
}
