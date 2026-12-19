import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

class CountdownDays extends StatelessWidget {
  const CountdownDays({super.key, required this.days});

  final int days;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      SizedBox(
        width: 76,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$days',
              style: GoogleFonts.outfit(
                fontSize: 40,
                fontWeight: FontWeight.w700,
                color: AppColors.violet600,
                height: 1.05,
              ),
            ),
            Text(
              days > 1 ? t.person.dayMany : t.person.dayOne,
              style: AppTypo.body.copyWith(fontSize: 15),
            ),
          ],
        ),
      ),
      const VerticalDivider(color: AppColors.violet100, thickness: 1.5),
      const SizedBox(width: AppSpacing.m),
    ],
  );
}
