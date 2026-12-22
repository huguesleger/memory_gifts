import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

class BirthdaySection extends StatelessWidget {
  const BirthdaySection({
    super.key,
    required this.title,
    required this.hint,
    required this.children,
  });

  final String title;
  final String hint;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(title, style: AppTypo.sectionTitle.copyWith(fontSize: 22)),
          const Spacer(),
          Text(
            hint,
            style: GoogleFonts.inter(fontSize: 15, color: AppColors.ink2),
          ),
        ],
      ),
      const SizedBox(height: AppSpacing.m),
      ...children,
    ],
  );
}
