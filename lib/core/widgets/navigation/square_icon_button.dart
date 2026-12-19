import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class SquareIconButton extends StatelessWidget {
  const SquareIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.showBadge = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool showBadge;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tooltip,
    child: Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.fieldBorder,
        side: const BorderSide(color: AppColors.violet100, width: 1.5),
      ),
      child: InkWell(
        borderRadius: AppRadius.fieldBorder,
        onTap: onTap,
        child: SizedBox.square(
          dimension: 52,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(icon, color: AppColors.ink),
              if (showBadge)
                const Positioned(
                  top: 13,
                  right: 13,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.apricot,
                      shape: BoxShape.circle,
                      border: Border.fromBorderSide(
                        BorderSide(color: AppColors.white, width: 2),
                      ),
                    ),
                    child: SizedBox.square(dimension: 11),
                  ),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
