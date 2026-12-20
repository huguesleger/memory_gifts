import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/useful_info/presentation/useful_info_editing.dart';
import 'package:memory_gifts/features/useful_info/presentation/useful_info_wording.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/colors_card.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/sizes_card.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/tags_card.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/useful_info_header.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/info_tag.dart';

class UsefulInfoSection extends StatelessWidget {
  const UsefulInfoSection({
    super.key,
    required this.info,
    required this.editor,
    required this.wording,
  });

  final UsefulInfo info;
  final UsefulInfoEditing editor;
  final UsefulInfoWording wording;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.m,
    children: [
      UsefulInfoHeader(wording: wording),
      SizesCard(
        title: wording.sizes,
        info: info,
        onTop: editor.changeTop,
        onBottom: editor.changeBottom,
        onShoes: editor.changeShoes,
      ),
      ColorsCard(
        title: wording.colors,
        colors: info.colors,
        onToggle: editor.toggleColor,
      ),
      TagsCard(
        icon: LucideIcons.triangleAlert,
        colors: (AppColors.apricotLight, AppColors.apricotDark),
        title: t.usefulInfo.allergiesTitle,
        hint: t.usefulInfo.allergiesHint,
        prompt: t.usefulInfo.allergyPrompt,
        tone: const WarningTone(),
        tags: info.allergies,
        onAdd: editor.addAllergy,
        onRemove: editor.removeAllergy,
      ),
      TagsCard(
        icon: LucideIcons.package,
        colors: (AppColors.mint, AppColors.mintDark),
        title: wording.owned,
        hint: t.usefulInfo.ownedHint,
        prompt: t.usefulInfo.ownedPrompt,
        tone: const OwnedTone(),
        tags: info.owned,
        onAdd: editor.addOwned,
        onRemove: editor.removeOwned,
      ),
    ],
  );
}
