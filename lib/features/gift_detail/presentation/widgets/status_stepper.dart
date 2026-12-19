import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/step_marker.dart';

class StatusStepper extends StatelessWidget {
  const StatusStepper({super.key, required this.current});

  final int current;

  @override
  Widget build(BuildContext context) {
    final steps = t.giftDetail.steps;
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s,
        20,
        AppSpacing.s,
        AppSpacing.m,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.cardBorder,
        border: Border.all(color: AppColors.violet100, width: 1.5),
      ),
      child: Row(
        children: [
          for (final (index, label) in steps.indexed)
            Expanded(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _line(
                          index > 0 && index <= current,
                          visible: index > 0,
                        ),
                      ),
                      StepMarker(
                        state: index < current
                            ? const StepDone()
                            : index == current
                            ? const StepCurrent()
                            : const StepTodo(),
                      ),
                      Expanded(
                        child: _line(
                          index < current,
                          visible: index < steps.length - 1,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.s),
                  Text(
                    label,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: index <= current
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: index <= current
                          ? AppColors.ink
                          : AppColors.ink2.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _line(bool done, {required bool visible}) => Container(
    height: 3,
    color: visible
        ? (done ? AppColors.violet600 : AppColors.violet100)
        : Colors.transparent,
  );
}
