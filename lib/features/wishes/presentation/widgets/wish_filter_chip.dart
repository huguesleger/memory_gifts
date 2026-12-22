import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class WishFilterChip extends StatelessWidget {
  const WishFilterChip({
    super.key,
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: isSelected ? AppColors.violet600 : AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.fieldBorder,
      side: BorderSide(
        color: isSelected ? AppColors.violet600 : AppColors.violet100,
        width: 1.5,
      ),
    ),
    child: InkWell(
      borderRadius: AppRadius.fieldBorder,
      onTap: onTap,
      child: Container(
        height: 46,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
        alignment: Alignment.center,
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(text: label),
              TextSpan(
                text: '  $count',
                style: TextStyle(
                  color: isSelected
                      ? AppColors.white.withValues(alpha: 0.6)
                      : AppColors.ink2.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isSelected ? AppColors.white : AppColors.ink,
          ),
        ),
      ),
    ),
  );
}
