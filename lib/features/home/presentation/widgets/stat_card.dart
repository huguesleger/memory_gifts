import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/dashed/dashed_border_painter.dart';
import 'package:memory_gifts/features/home/presentation/widgets/stat_card_content.dart';

class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.title,
    required this.action,
    required this.isEmpty,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final String title;
  final String action;
  final bool isEmpty;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final content = StatCardContent(
      icon: icon,
      iconColor: iconColor,
      iconBackground: iconBackground,
      title: title,
      action: action,
    );
    return isEmpty
        ? CustomPaint(
            painter: const DashedBorderPainter(
              color: AppColors.violet300,
              fill: Colors.transparent,
              radius: AppRadius.card,
            ),
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                borderRadius: AppRadius.cardBorder,
                onTap: onTap,
                child: content,
              ),
            ),
          )
        : Material(
            color: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.cardBorder,
              side: const BorderSide(color: AppColors.violet100, width: 1.5),
            ),
            child: InkWell(
              borderRadius: AppRadius.cardBorder,
              onTap: onTap,
              child: content,
            ),
          );
  }
}
