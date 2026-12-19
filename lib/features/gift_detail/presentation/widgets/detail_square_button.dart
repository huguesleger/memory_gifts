import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class DetailSquareButton extends StatelessWidget {
  const DetailSquareButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tooltip,
    child: Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.fieldBorder),
      child: InkWell(
        borderRadius: AppRadius.fieldBorder,
        onTap: onTap,
        child: SizedBox.square(
          dimension: 52,
          child: Icon(icon, color: AppColors.ink),
        ),
      ),
    ),
  );
}
