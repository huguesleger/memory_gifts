import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class SetupStepHeader extends StatelessWidget {
  const SetupStepHeader({
    super.key,
    required this.step,
    required this.total,
    required this.label,
    required this.onSkip,
  });

  final int step;
  final int total;
  final String label;
  final Option<VoidCallback> onSkip;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              t.common.setupStep(step: step, total: total, label: label),
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.ink2,
              ),
            ),
          ),
          TextButton(
            onPressed: onSkip.toNullable(),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.violet600,
              textStyle: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: Text(t.common.later),
          ),
        ],
      ),
      const SizedBox(height: AppSpacing.s),
      Row(
        children: List.generate(
          total,
          (index) => Expanded(
            child: Container(
              height: 6,
              margin: EdgeInsets.only(left: index == 0 ? 0 : AppSpacing.s),
              decoration: BoxDecoration(
                color: index < step ? AppColors.violet600 : AppColors.violet100,
                borderRadius: AppRadius.pillBorder,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
