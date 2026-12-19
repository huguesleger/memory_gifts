import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

class WishesHeader extends StatelessWidget {
  const WishesHeader({super.key, required this.showSubtitle});

  final bool showSubtitle;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(t.wishes.title, style: AppTypo.displayTitle.copyWith(fontSize: 32)),
      if (showSubtitle) ...[
        const SizedBox(height: 4),
        Text(
          t.wishes.subtitle,
          style: AppTypo.body.copyWith(fontSize: 16, height: 1.4),
        ),
      ],
    ],
  );
}
