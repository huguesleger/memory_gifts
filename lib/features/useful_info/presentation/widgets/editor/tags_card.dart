import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/add_tag_sheet.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/dashed_add_button.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/info_card.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/info_tag.dart';

class TagsCard extends StatelessWidget {
  const TagsCard({
    super.key,
    required this.icon,
    required this.colors,
    required this.title,
    required this.hint,
    required this.prompt,
    required this.tone,
    required this.tags,
    required this.onAdd,
    required this.onRemove,
  });

  final IconData icon;
  final (Color, Color) colors;
  final String title;
  final String hint;
  final String prompt;
  final InfoTagTone tone;
  final List<String> tags;
  final ValueChanged<String> onAdd;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) => InfoCard(
    icon: icon,
    colors: colors,
    title: title,
    hint: Some(hint),
    child: Wrap(
      spacing: AppSpacing.s,
      runSpacing: AppSpacing.s + 2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final tag in tags)
          Semantics(
            label: t.usefulInfo.remove(item: tag),
            child: InfoTag(
              label: tag,
              tone: tone,
              onRemove: Some(() => onRemove(tag)),
            ),
          ),
        DashedAddButton(
          onTap: () => showAddTagSheet(
            context,
            title: title,
            hint: prompt,
          ).then((value) => value.match(() {}, onAdd)),
        ),
      ],
    ),
  );
}
