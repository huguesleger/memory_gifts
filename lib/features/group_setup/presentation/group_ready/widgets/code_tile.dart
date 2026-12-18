import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class CodeTile extends StatelessWidget {
  const CodeTile({super.key, required this.character});

  final String character;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 0.82,
    child: Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.fieldBorder,
      ),
      child: Text(
        character,
        style: GoogleFonts.outfit(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.violet700,
        ),
      ),
    ),
  );
}
