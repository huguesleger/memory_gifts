import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/setup/setup_header_mode.dart';
import 'package:memory_gifts/core/widgets/setup/setup_progress_bar.dart';

class SetupStepHeader extends StatelessWidget {
  const SetupStepHeader({
    super.key,
    required this.step,
    required this.total,
    required this.mode,
  });

  final int step;
  final int total;
  final SetupHeaderMode mode;

  static TextStyle get _stepStyle => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.ink2,
  );

  static ButtonStyle get _linkStyle => TextButton.styleFrom(
    foregroundColor: AppColors.violet600,
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s),
    textStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
  );

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Row(
        children: switch (mode) {
          SetupHeaderSkip(:final label, :final onSkip) => [
            Expanded(
              child: Text(
                t.common.setupStep(step: step, total: total, label: label),
                style: _stepStyle,
              ),
            ),
            TextButton(
              onPressed: onSkip.toNullable(),
              style: _linkStyle,
              child: Text(t.common.later),
            ),
          ],
          SetupHeaderBack() => [
            TextButton.icon(
              onPressed: () => Navigator.of(context).maybePop(),
              style: _linkStyle,
              icon: const Icon(LucideIcons.chevronLeft, size: 24),
              label: Text(t.common.back),
            ),
            const Spacer(),
            Text(
              t.common.setupStepShort(step: step, total: total),
              style: _stepStyle,
            ),
          ],
        },
      ),
      const SizedBox(height: AppSpacing.s),
      SetupProgressBar(step: step, total: total),
    ],
  );
}
