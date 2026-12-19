import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class TapCard extends StatelessWidget {
  const TapCard({
    super.key,
    required this.onTap,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.m + 2),
  });

  final VoidCallback onTap;
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.cardBorder,
      side: const BorderSide(color: AppColors.violet100, width: 1.5),
    ),
    child: InkWell(
      borderRadius: AppRadius.cardBorder,
      onTap: onTap,
      child: Padding(padding: padding, child: child),
    ),
  );
}
