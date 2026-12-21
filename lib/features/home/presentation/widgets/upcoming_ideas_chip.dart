import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/home/presentation/model/upcoming_birthday.dart';

class UpcomingIdeasChip extends StatelessWidget {
  const UpcomingIdeasChip({
    super.key,
    required this.birthday,
    required this.color,
  });

  final UpcomingBirthday birthday;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final isReserved = birthday.myReservation.isSome();
    final foreground = isReserved
        ? AppColors.violet600
        : birthday.ideaCount == 0
        ? AppColors.pinkDark
        : color;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.m - 4,
        vertical: AppSpacing.xs + 2,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.chipBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.xs,
        children: [
          if (isReserved) Icon(LucideIcons.check, size: 16, color: foreground),
          Flexible(
            child: Text(
              isReserved
                  ? t.home.giftReserved
                  : birthday.ideaCount == 0
                  ? t.home.ideasNone
                  : switch (birthday.availableIdeas) {
                      0 => t.home.freeIdeasNone,
                      1 => t.home.freeIdeasOne,
                      final n => t.home.freeIdeasMany(n: n),
                    },
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: foreground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
