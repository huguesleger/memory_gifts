import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class PreviewWarning extends StatelessWidget {
  const PreviewWarning({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.s + 2),
    child: Row(
      children: [
        const Icon(LucideIcons.info, size: 18, color: AppColors.apricotDark),
        const SizedBox(width: AppSpacing.s),
        Expanded(
          child: Text(
            t.giftForm.previewUnavailable,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: AppColors.apricotDark,
            ),
          ),
        ),
      ],
    ),
  );
}
