import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class SetupIntro extends StatelessWidget {
  const SetupIntro({
    super.key,
    required this.title,
    required this.subtitle,
    this.textAlign = TextAlign.start,
  });

  final String title;
  final InlineSpan subtitle;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: textAlign == TextAlign.center
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start,
    children: [
      Text(
        title,
        textAlign: textAlign,
        style: GoogleFonts.outfit(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
          height: 1.15,
        ),
      ),
      const SizedBox(height: AppSpacing.m - 4),
      Text.rich(
        subtitle,
        textAlign: textAlign,
        style: GoogleFonts.inter(
          fontSize: 16,
          color: AppColors.ink2,
          height: 1.45,
        ),
      ),
    ],
  );
}
