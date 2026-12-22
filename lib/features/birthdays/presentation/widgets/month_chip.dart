import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class MonthChip extends StatelessWidget {
  const MonthChip({
    super.key,
    required this.label,
    required this.dots,
    required this.isSelected,
    required this.onTap,
    this.isMuted = false,
  });

  static const int _maxDots = 3;

  final String label;
  final int dots;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isMuted;

  @override
  Widget build(BuildContext context) {
    return Material(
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
        child: SizedBox(
          width: 68,
          height: 76,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: AppSpacing.xs + 2,
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w600,
                  color: isSelected
                      ? AppColors.white
                      : isMuted
                      ? AppColors.ink2.withValues(alpha: 0.5)
                      : AppColors.ink,
                ),
              ),
              SizedBox(
                height: 7,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 4,
                  children: [
                    for (var i = 0; i < dots.clamp(0, _maxDots); i++)
                      Container(
                        width: 7,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected
                              ? AppColors.apricot
                              : AppColors.violet600,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
