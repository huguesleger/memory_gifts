import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/info/tag_input.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/info_tag.dart';

class TagsEditor extends StatelessWidget {
  const TagsEditor({
    super.key,
    required this.tags,
    required this.tone,
    required this.hint,
    required this.onAdd,
    required this.onRemove,
  });

  final List<String> tags;
  final InfoTagTone tone;
  final String hint;
  final ValueChanged<String> onAdd;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.m,
    children: [
      if (tags.isNotEmpty)
        Wrap(
          spacing: AppSpacing.s,
          runSpacing: AppSpacing.s,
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
          ],
        ),
      TagInput(hint: hint, onAdd: onAdd),
    ],
  );
}
