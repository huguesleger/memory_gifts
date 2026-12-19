import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Expanded(child: Divider(color: AppColors.violet100, thickness: 1)),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m - 4),
        child: Text(
          label,
          style: GoogleFonts.inter(fontSize: 14.5, color: AppColors.ink2),
        ),
      ),
      const Expanded(child: Divider(color: AppColors.violet100, thickness: 1)),
    ],
  );
}
