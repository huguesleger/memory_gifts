import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/person/presentation/widgets/info_chip.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/useful_info/presentation/color_catalog.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/color_dot.dart';

class GoodToKnowChips extends StatelessWidget {
  const GoodToKnowChips({super.key, required this.info});

  static const int _maxDots = 4;

  final UsefulInfo info;

  String get _owned => info.owned.length == 1
      ? t.usefulInfo.ownedShort(item: info.owned.first)
      : t.usefulInfo.ownedMore(
          item: info.owned.first,
          n: info.owned.length - 1,
        );

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.s + 2,
    runSpacing: AppSpacing.s + 2,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      if (info.top.isNotEmpty)
        InfoChip(label: t.person.sizeTop(size: info.top)),
      if (info.bottom.isNotEmpty)
        InfoChip(label: t.person.sizeBottom(size: info.bottom)),
      if (info.shoes.isNotEmpty)
        InfoChip(label: t.person.sizeShoes(size: info.shoes)),
      if (info.allergies.isNotEmpty)
        InfoChip(label: info.allergies.first, foreground: AppColors.error),
      if (info.owned.isNotEmpty)
        InfoChip(label: _owned, foreground: AppColors.mintDark),
      if (info.colors.isNotEmpty)
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.xs,
          children: [
            for (final key in info.colors.take(_maxDots))
              ...catalogColor(key).match(
                () => const <Widget>[],
                (color) => [ColorDot(color: color, size: 26)],
              ),
          ],
        ),
    ],
  );
}
