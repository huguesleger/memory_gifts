import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class PeriodChip extends StatelessWidget {
  const PeriodChip({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onSelected,
  });

  final String label;
  final int value;
  final List<(int, String)> options;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => PopupMenuButton<int>(
    initialValue: value,
    onSelected: onSelected,
    constraints: const BoxConstraints(maxHeight: 320),
    color: AppColors.white,
    shape: RoundedRectangleBorder(borderRadius: AppRadius.fieldBorder),
    itemBuilder: (_) => options
        .map(
          (option) => PopupMenuItem(value: option.$1, child: Text(option.$2)),
        )
        .toList(),
    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.m,
        vertical: AppSpacing.s + 2,
      ),
      decoration: BoxDecoration(
        color: AppColors.violet100,
        borderRadius: AppRadius.fieldBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.violet700,
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          const Icon(
            LucideIcons.chevronDown,
            size: 20,
            color: AppColors.violet700,
          ),
        ],
      ),
    ),
  );
}
