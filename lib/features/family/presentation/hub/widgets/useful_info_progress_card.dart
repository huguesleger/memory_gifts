import 'package:fpdart/fpdart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/useful_info_progress.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/progress_segments.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';

class UsefulInfoProgressCard extends StatelessWidget {
  const UsefulInfoProgressCard({
    super.key,
    required this.info,
    required this.onComplete,
  });

  final UsefulInfo info;
  final VoidCallback onComplete;

  @override
  Widget build(BuildContext context) {
    final soft = AppColors.white.withValues(alpha: 0.75);
    final parts = info.filledParts;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 14),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.12),
        borderRadius: AppRadius.cardBorder,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  t.family.usefulInfo.title,
                  style: GoogleFonts.inter(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                ),
              ),
              Text(
                t.family.usefulInfo.progress(
                  n: info.filledCount,
                  total: parts.length,
                ),
                style: GoogleFonts.inter(fontSize: 15, color: soft),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.m - 4),
          ProgressSegments(filled: parts),
          Row(
            children: [
              Expanded(
                child: Text(
                  info.firstMissing.getOrElse(
                    () => t.family.usefulInfo.complete,
                  ),
                  style: GoogleFonts.inter(fontSize: 14.5, color: soft),
                ),
              ),
              TextButton(
                onPressed: onComplete,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s),
                ),
                child: Text(
                  info.firstMissing.isSome()
                      ? t.family.usefulInfo.fill
                      : t.family.usefulInfo.edit,
                  style: GoogleFonts.inter(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
