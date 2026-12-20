import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/useful_info/presentation/color_catalog.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/color_chip.dart';

Future<void> showColorPickerSheet(
  BuildContext context, {
  required String title,
  required List<String> selected,
  required ValueChanged<String> onToggle,
}) => showModalBottomSheet<void>(
  context: context,
  showDragHandle: true,
  isScrollControlled: true,
  backgroundColor: AppColors.white,
  builder: (_) =>
      _ColorPicker(title: title, initial: selected, onToggle: onToggle),
);

class _ColorPicker extends StatefulWidget {
  const _ColorPicker({
    required this.title,
    required this.initial,
    required this.onToggle,
  });

  final String title;
  final List<String> initial;
  final ValueChanged<String> onToggle;

  @override
  State<_ColorPicker> createState() => _ColorPickerState();
}

class _ColorPickerState extends State<_ColorPicker> {
  late Set<String> _selected = widget.initial.toSet();

  void _toggle(String key) {
    widget.onToggle(key);
    setState(
      () => _selected = _selected.contains(key)
          ? (_selected.toSet()..remove(key))
          : {..._selected, key},
    );
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, AppSpacing.m),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: AppTypo.sectionTitle.copyWith(fontSize: 22),
          ),
          const SizedBox(height: AppSpacing.m),
          Wrap(
            spacing: AppSpacing.s,
            runSpacing: AppSpacing.s,
            children: [
              for (final MapEntry(:key, :value) in colorCatalog.entries)
                ColorChip(
                  color: value,
                  label: colorName(key),
                  isSelected: _selected.contains(key),
                  onTap: () => _toggle(key),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.l),
          AppButton.primary(
            label: t.usefulInfo.done,
            onPressed: Some(() => Navigator.of(context).pop()),
          ),
        ],
      ),
    ),
  );
}
