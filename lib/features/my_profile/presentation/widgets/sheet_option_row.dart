import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';

class SheetOptionRow extends StatelessWidget {
  const SheetOptionRow({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDanger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDanger;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: AppRadius.fieldBorder,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.m - 2),
      child: Row(
        children: [
          IconSquare(
            icon: icon,
            background: isDanger ? AppColors.errorLight : AppColors.violet100,
            foreground: isDanger ? AppColors.error : AppColors.violet600,
          ),
          const SizedBox(width: AppSpacing.m),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: isDanger ? AppColors.error : AppColors.ink,
            ),
          ),
        ],
      ),
    ),
  );
}
