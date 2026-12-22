import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/info_kind.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/info/colors_editor.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/info/sizes_editor.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/info/tags_editor.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/useful_info/presentation/useful_info_editing.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/info_tag.dart';

class InfoEditor extends StatelessWidget {
  const InfoEditor({
    super.key,
    required this.kind,
    required this.info,
    required this.editor,
  });

  final InfoKind kind;
  final UsefulInfo info;
  final UsefulInfoEditing editor;

  @override
  Widget build(BuildContext context) => switch (kind) {
    SizesInfo() => SizesEditor(info: info, editor: editor),
    ColorsInfo() => ColorsEditor(
      selected: info.colors,
      onToggle: editor.toggleColor,
    ),
    AllergiesInfo() => TagsEditor(
      tags: info.allergies,
      tone: const WarningTone(),
      hint: t.usefulInfo.allergyPrompt,
      onAdd: editor.addAllergy,
      onRemove: editor.removeAllergy,
    ),
    OwnedInfo() => TagsEditor(
      tags: info.owned,
      tone: const OwnedTone(),
      hint: t.usefulInfo.ownedPrompt,
      onAdd: editor.addOwned,
      onRemove: editor.removeOwned,
    ),
  };
}
