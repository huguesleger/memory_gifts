import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/home/presentation/widgets/birthday_texts.dart';

class DaysLeftChip extends StatelessWidget {
  const DaysLeftChip({super.key, required this.daysLeft});

  final int daysLeft;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.m - 4,
      vertical: AppSpacing.xs + 2,
    ),
    decoration: BoxDecoration(
      color: AppColors.apricot,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.cake_outlined, size: 16, color: AppColors.ink),
        const SizedBox(width: AppSpacing.xs + 2),
        Text(
          daysLeftLabel(daysLeft),
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
        ),
      ],
    ),
  );
}
