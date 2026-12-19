import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class SettingsInfo extends StatelessWidget {
  const SettingsInfo({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.m + 2),
    decoration: BoxDecoration(
      color: AppColors.violet100,
      borderRadius: AppRadius.cardBorder,
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(LucideIcons.bell, size: 22, color: AppColors.violet600),
        const SizedBox(width: AppSpacing.m - 4),
        Expanded(
          child: Text(
            t.family.settings.info,
            style: GoogleFonts.inter(
              fontSize: 15,
              height: 1.45,
              color: AppColors.violet700,
            ),
          ),
        ),
      ],
    ),
  );
}
