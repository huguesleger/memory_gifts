import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class FilterPill extends StatelessWidget {
  const FilterPill({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.trailing = const SizedBox.shrink(),
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    final isActive =
        isSelected && !(Skeletonizer.maybeOf(context)?.enabled ?? false);
    return Material(
      color: isActive ? AppColors.ink : AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.fieldBorder,
        side: BorderSide(
          color: isActive ? AppColors.ink : AppColors.violet100,
          width: 1.5,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.fieldBorder,
        child: Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m - 2),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isActive ? AppColors.white : AppColors.ink2,
                ),
              ),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}
