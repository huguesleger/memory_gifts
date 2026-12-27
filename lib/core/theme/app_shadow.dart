import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class AppShadow {
  static final List<BoxShadow> floating = [
    BoxShadow(
      color: AppColors.violet600.withValues(alpha: 0.12),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];
}
