import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class NameSuggestions extends StatelessWidget {
  const NameSuggestions({super.key, required this.onSelected});

  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        t.groupSetup.create.suggestionsLabel,
        style: GoogleFonts.inter(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.ink2,
        ),
      ),
      const SizedBox(height: AppSpacing.m - 4),
      Wrap(
        spacing: AppSpacing.s,
        runSpacing: AppSpacing.s,
        children: t.groupSetup.create.suggestions
            .map(
              (suggestion) => ActionChip(
                label: Text(suggestion),
                onPressed: () => onSelected(suggestion),
                backgroundColor: AppColors.white,
                side: const BorderSide(color: AppColors.violet100, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.fieldBorder,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.s,
                  vertical: AppSpacing.s,
                ),
                labelStyle: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: AppColors.violet700,
                ),
              ),
            )
            .toList(),
      ),
    ],
  );
}
