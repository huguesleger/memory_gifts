import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class InfoChip extends StatelessWidget {
  const InfoChip({
    super.key,
    required this.label,
    this.foreground = AppColors.ink,
  });

  final String label;
  final Color foreground;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.m + 2,
      vertical: AppSpacing.s + 2,
    ),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: AppRadius.chipBorder,
    ),
    child: Text(
      label,
      style: GoogleFonts.inter(
        fontSize: 15.5,
        fontWeight: FontWeight.w600,
        color: foreground,
      ),
    ),
  );
}
