import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class MonthArrow extends StatelessWidget {
  const MonthArrow({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final Option<VoidCallback> onPressed;

  @override
  Widget build(BuildContext context) => IconButton.filled(
    icon: Icon(icon),
    tooltip: tooltip,
    iconSize: 26,
    onPressed: onPressed.toNullable(),
    style: IconButton.styleFrom(
      fixedSize: const Size.square(44),
      backgroundColor: AppColors.violet100,
      foregroundColor: AppColors.violet700,
      disabledBackgroundColor: AppColors.violet50,
      disabledForegroundColor: AppColors.violet300,
    ),
  );
}
