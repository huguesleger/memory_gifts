import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class CodeBox extends StatelessWidget {
  const CodeBox({super.key, required this.character, required this.isActive});

  final String character;
  final bool isActive;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: 0.85,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.fieldBorder,
        border: Border.all(
          color: isActive ? AppColors.violet600 : AppColors.violet100,
          width: 1.5,
        ),
      ),
      child: character.isEmpty && isActive
          ? Container(width: 2, height: 26, color: AppColors.violet600)
          : Text(
              character,
              style: GoogleFonts.outfit(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
    ),
  );
}
