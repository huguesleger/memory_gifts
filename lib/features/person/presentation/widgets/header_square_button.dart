import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class HeaderSquareButton extends StatelessWidget {
  const HeaderSquareButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: tooltip,
    onPressed: onTap,
    style: IconButton.styleFrom(
      backgroundColor: AppColors.white.withValues(alpha: 0.16),
      fixedSize: const Size.square(52),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.fieldBorder),
    ),
    icon: Icon(icon, size: 30, color: AppColors.white),
  );
}
