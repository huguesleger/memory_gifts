import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/useful_info/presentation/color_catalog.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/color_chip.dart';

class ColorsEditor extends StatelessWidget {
  const ColorsEditor({
    super.key,
    required this.selected,
    required this.onToggle,
  });

  final List<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.s,
    runSpacing: AppSpacing.s,
    children: [
      for (final MapEntry(:key, :value) in colorCatalog.entries)
        ColorChip(
          color: value,
          label: colorName(key),
          isSelected: selected.contains(key),
          onTap: () => onToggle(key),
        ),
    ],
  );
}
