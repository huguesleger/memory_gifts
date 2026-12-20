import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';

class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.icon,
    required this.colors,
    required this.title,
    required this.child,
    this.hint = const None(),
  });

  final IconData icon;
  final (Color, Color) colors;
  final String title;
  final Option<String> hint;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.m + 2),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: AppRadius.cardBorder,
      border: Border.all(color: AppColors.violet100, width: 1.5),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconSquare(
              icon: icon,
              background: colors.$1,
              foreground: colors.$2,
            ),
            const SizedBox(width: AppSpacing.m - 2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypo.itemTitle.copyWith(fontSize: 17)),
                  ...hint.match(
                    () => const <Widget>[],
                    (text) => [
                      Text(text, style: AppTypo.body.copyWith(fontSize: 14)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.m),
        child,
      ],
    ),
  );
}
