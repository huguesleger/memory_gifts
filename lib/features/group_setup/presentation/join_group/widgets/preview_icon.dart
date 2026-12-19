import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/cubit/join_group_state.dart';

class PreviewIcon extends StatelessWidget {
  const PreviewIcon({super.key, required this.preview});

  final GroupPreview preview;

  @override
  Widget build(BuildContext context) => Container(
    width: 52,
    height: 52,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: switch (preview) {
        PreviewFound() => AppColors.violet100,
        PreviewFailed() => AppColors.error.withValues(alpha: 0.1),
        PreviewIdle() || PreviewLoading() => AppColors.violet50,
      },
      borderRadius: AppRadius.fieldBorder,
    ),
    child: switch (preview) {
      PreviewLoading() => const SizedBox.square(
        dimension: 22,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: AppColors.violet600,
        ),
      ),
      PreviewFailed() => const Icon(
        LucideIcons.circleAlert,
        color: AppColors.error,
      ),
      PreviewFound() => const Icon(
        LucideIcons.users,
        color: AppColors.violet600,
      ),
      PreviewIdle() => const Icon(
        LucideIcons.users,
        color: AppColors.violet300,
      ),
    },
  );
}
