import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/person/presentation/widgets/good_to_know_section.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/useful_info/presentation/color_catalog.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/color_dot.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/info_tag.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/size_tiles.dart';

Future<void> showGoodToKnowSheet(
  BuildContext context, {
  required String name,
  required UsefulInfo info,
}) => showModalBottomSheet<void>(
  context: context,
  showDragHandle: true,
  isScrollControlled: true,
  backgroundColor: AppColors.white,
  builder: (_) => SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, AppSpacing.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.l,
        children: [
          Text(
            t.usefulInfo.goodToKnowFor(name: name),
            style: AppTypo.sectionTitle.copyWith(fontSize: 22),
          ),
          if (info.hasSizes)
            GoodToKnowSection(
              title: t.usefulInfo.sizes,
              child: SizeTiles(info: info),
            ),
          if (info.colors.isNotEmpty)
            GoodToKnowSection(
              title: t.usefulInfo.colorsTitle,
              child: Wrap(
                spacing: AppSpacing.m,
                runSpacing: AppSpacing.s,
                children: [
                  for (final key in info.colors)
                    ...catalogColor(key).match(
                      () => const <Widget>[],
                      (color) => [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: AppSpacing.s,
                          children: [
                            ColorDot(color: color),
                            Text(colorName(key), style: AppTypo.body),
                          ],
                        ),
                      ],
                    ),
                ],
              ),
            ),
          if (info.allergies.isNotEmpty)
            GoodToKnowSection(
              title: t.usefulInfo.allergiesTitle,
              child: _tags(info.allergies, const WarningTone()),
            ),
          if (info.owned.isNotEmpty)
            GoodToKnowSection(
              title: t.usefulInfo.ownedTitle,
              child: _tags(info.owned, const OwnedTone()),
            ),
        ],
      ),
    ),
  ),
);

Widget _tags(List<String> tags, InfoTagTone tone) => Wrap(
  spacing: AppSpacing.s,
  runSpacing: AppSpacing.s,
  children: [
    for (final tag in tags)
      InfoTag(label: tag, tone: tone, onRemove: const None()),
  ],
);
