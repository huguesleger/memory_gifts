import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class SelectedBadge extends StatelessWidget {
  const SelectedBadge({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(3),
    decoration: BoxDecoration(
      color: AppColors.violet600,
      shape: BoxShape.circle,
      border: Border.all(color: AppColors.white, width: 2),
    ),
    child: const Icon(LucideIcons.check, size: 12, color: AppColors.white),
  );
}
