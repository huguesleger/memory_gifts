import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class OccasionChip extends StatelessWidget {
  const OccasionChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: isSelected,
    child: Material(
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
          height: PriceOccasionMetrics.height,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          alignment: Alignment.center,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: isSelected ? AppColors.white : AppColors.violet600,
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class PriceOccasionMetrics {
  static const double height = 56;
}
