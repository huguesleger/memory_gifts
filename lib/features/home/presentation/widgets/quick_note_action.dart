import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class QuickNoteAction extends StatelessWidget {
  const QuickNoteAction({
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
      backgroundColor: AppColors.violet100,
      fixedSize: const Size.square(48),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.fieldBorder),
    ),
    icon: Icon(icon, color: AppColors.violet600),
  );
}
