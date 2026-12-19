import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class CopiedLinkCard extends StatelessWidget {
  const CopiedLinkCard({super.key, required this.link, required this.onUse});

  final String link;
  final VoidCallback onUse;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.m),
    decoration: BoxDecoration(
      color: AppColors.violet50,
      borderRadius: AppRadius.cardBorder,
      border: Border.all(color: AppColors.violet100, width: 1.5),
    ),
    child: Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: AppRadius.fieldBorder,
          ),
          child: const Icon(
            LucideIcons.clipboard,
            size: 22,
            color: AppColors.violet600,
          ),
        ),
        const SizedBox(width: AppSpacing.m - 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.home.copiedLink,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.violet600,
                ),
              ),
              Text(
                link,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.inter(fontSize: 15, color: AppColors.ink),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.s),
        AppButton.primary(
          label: t.home.useLink,
          isExpanded: false,
          onPressed: Some(onUse),
        ),
      ],
    ),
  );
}
