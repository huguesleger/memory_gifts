import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/useful_info/presentation/color_catalog.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/color_dot.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/info_tag.dart';

class GoodToKnowSummary extends StatelessWidget {
  const GoodToKnowSummary({super.key, required this.info});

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
    spacing: AppSpacing.s,
    runSpacing: AppSpacing.s,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      if (info.colors.isNotEmpty)
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.xs,
          children: [
            for (final key in info.colors.take(_maxDots))
              ...catalogColor(key).match(
                () => const <Widget>[],
                (color) => [ColorDot(color: color, size: 24)],
              ),
          ],
        ),
      if (info.allergies.isNotEmpty)
        InfoTag(
          label: info.allergies.first,
          tone: const WarningTone(),
          leading: const Some(LucideIcons.triangleAlert),
          isCompact: true,
        ),
      if (info.owned.isNotEmpty)
        InfoTag(label: _owned, tone: const OwnedTone(), isCompact: true),
    ],
  );
}
