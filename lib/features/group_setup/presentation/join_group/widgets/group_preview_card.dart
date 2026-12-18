import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/failures/failure_message.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/dashed/dashed_border_painter.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/cubit/join_group_state.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/widgets/preview_icon.dart';

class GroupPreviewCard extends StatelessWidget {
  const GroupPreviewCard({super.key, required this.preview});

  final GroupPreview preview;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: DashedBorderPainter(
      color: preview is PreviewFound
          ? AppColors.violet600
          : AppColors.violet300,
      fill: AppColors.white.withValues(alpha: preview is PreviewFound ? 1 : 0),
      radius: AppRadius.card,
    ),
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.m + 2),
      child: Row(
        children: [
          PreviewIcon(preview: preview),
          const SizedBox(width: AppSpacing.m),
          Expanded(child: _content),
        ],
      ),
    ),
  );

  Widget get _content => switch (preview) {
    PreviewIdle() => _text(t.groupSetup.join.previewIdle, AppColors.ink2),
    PreviewLoading() => _text(t.groupSetup.join.previewLoading, AppColors.ink2),
    PreviewFailed(:final failure) => _text(
      failureMessage(failure),
      AppColors.error,
    ),
    PreviewFound(:final name) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _text(t.groupSetup.join.previewFound, AppColors.ink2),
        Text(
          name,
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
        ),
      ],
    ),
  };

  Widget _text(String text, Color color) => Text(
    text,
    style: GoogleFonts.inter(fontSize: 14, color: color, height: 1.45),
  );
}
