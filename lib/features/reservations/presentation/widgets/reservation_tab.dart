import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class ReservationTab extends StatelessWidget {
  const ReservationTab({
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
    color: isSelected ? AppColors.white : Colors.transparent,
    elevation: isSelected ? 2 : 0,
    shadowColor: AppColors.violet300.withValues(alpha: 0.3),
    shape: RoundedRectangleBorder(borderRadius: AppRadius.fieldBorder),
    child: InkWell(
      borderRadius: AppRadius.fieldBorder,
      onTap: onTap,
      child: SizedBox(
        height: 50,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s),
            child: Row(
              spacing: AppSpacing.s,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? AppColors.ink : AppColors.ink2,
                  ),
                ),
                Container(
                  constraints: const BoxConstraints(minWidth: 24),
                  height: 24,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.violet600
                        : AppColors.violet300.withValues(alpha: 0.3),
                    borderRadius: AppRadius.pillBorder,
                  ),
                  child: Text(
                    '$count',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? AppColors.white : AppColors.ink2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
