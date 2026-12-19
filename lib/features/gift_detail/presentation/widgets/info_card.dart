import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.child,
    this.trailing = const None(),
    this.onTap = const None(),
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final Widget child;
  final Option<Widget> trailing;
  final Option<VoidCallback> onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.cardBorder,
      side: const BorderSide(color: AppColors.violet100, width: 1.5),
    ),
    child: InkWell(
      borderRadius: AppRadius.cardBorder,
      onTap: onTap.toNullable(),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: AppRadius.fieldBorder,
              ),
              child: Icon(icon, color: iconColor),
            ),
            const SizedBox(width: AppSpacing.m),
            Expanded(child: child),
            ...trailing.match(
              () => const <Widget>[],
              (widget) => [const SizedBox(width: AppSpacing.s), widget],
            ),
          ],
        ),
      ),
    ),
  );
}
