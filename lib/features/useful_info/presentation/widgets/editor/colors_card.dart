import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/color_chip.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/color_picker_sheet.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/dashed_add_button.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/info_card.dart';
import 'package:memory_gifts/features/useful_info/presentation/color_catalog.dart';

class ColorsCard extends StatelessWidget {
  const ColorsCard({
    super.key,
    required this.colors,
    required this.title,
    required this.onToggle,
  });

  final List<String> colors;
  final String title;
  final ValueChanged<String> onToggle;

  void _pick(BuildContext context) => showColorPickerSheet(
    context,
    title: title,
    selected: colors,
    onToggle: onToggle,
  );

  @override
  Widget build(BuildContext context) => InfoCard(
    icon: LucideIcons.palette,
    colors: (AppColors.pinkLight, AppColors.pinkDark),
    title: title,
    child: Wrap(
      spacing: AppSpacing.s,
      runSpacing: AppSpacing.s + 2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final key in colors)
          ...catalogColor(key).match(
            () => const <Widget>[],
            (color) => [
              ColorChip(
                color: color,
                label: colorName(key),
                onTap: () => _pick(context),
              ),
            ],
          ),
        DashedAddButton(onTap: () => _pick(context)),
      ],
    ),
  );
}
