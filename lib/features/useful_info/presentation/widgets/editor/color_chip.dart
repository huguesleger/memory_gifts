import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/color_dot.dart';

class ColorChip extends StatelessWidget {
  const ColorChip({
    super.key,
    required this.color,
    required this.label,
    required this.onTap,
    this.isSelected = false,
  });

  final Color color;
  final String label;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) => Material(
    color: isSelected ? AppColors.violet100 : AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.fieldBorder,
      side: BorderSide(
        color: isSelected ? AppColors.violet600 : AppColors.violet100,
        width: 1.5,
      ),
    ),
    child: InkWell(
      onTap: onTap,
      borderRadius: AppRadius.fieldBorder,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 8, 14, 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.s,
          children: [
            ColorDot(color: color),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
