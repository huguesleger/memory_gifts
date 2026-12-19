import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/dashed/dashed_border_painter.dart';

class SelfAvatar extends StatelessWidget {
  const SelfAvatar({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: DashedBorderPainter(
      color: AppColors.violet300,
      fill: AppColors.white,
      radius: size / 2,
      dash: 4,
      gap: 4,
    ),
    child: SizedBox.square(
      dimension: size,
      child: const Icon(LucideIcons.heart, color: AppColors.violet600),
    ),
  );
}
