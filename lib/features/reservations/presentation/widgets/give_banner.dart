import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reservation_texts.dart';
import 'package:memory_gifts/features/reservations/presentation/model/reserved_item.dart';

class GiveBanner extends StatelessWidget {
  const GiveBanner({
    super.key,
    required this.item,
    required this.isPending,
    required this.onGiven,
  });

  final ReservedItem item;
  final bool isPending;
  final VoidCallback onGiven;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.m),
    decoration: BoxDecoration(
      color: AppColors.violet600,
      borderRadius: AppRadius.heroBorder,
    ),
    child: Row(
      spacing: AppSpacing.m - 2,
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.16),
            borderRadius: AppRadius.fieldBorder,
          ),
          child: const Icon(LucideIcons.gift, color: AppColors.white),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                bannerTitle(item),
                style: GoogleFonts.outfit(
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                  color: AppColors.white,
                ),
              ),
              Text(
                bannerSubtitle(item),
                style: GoogleFonts.inter(
                  fontSize: 15,
                  height: 1.4,
                  color: AppColors.white.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ),
        AppButton.light(
          label: t.reservations.bannerAction,
          isExpanded: false,
          onPressed: isPending ? const None() : Some(onGiven),
        ),
      ],
    ),
  );
}
