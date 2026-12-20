import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/size_tile.dart';

class SizeTiles extends StatelessWidget {
  const SizeTiles({super.key, required this.info});

  final UsefulInfo info;

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.s,
    children: [
      for (final (label, value) in [
        (t.usefulInfo.top, info.top),
        (t.usefulInfo.bottom, info.bottom),
        (t.usefulInfo.shoes, info.shoes),
      ])
        if (value.isNotEmpty)
          Expanded(
            child: SizeTile(label: label, value: value),
          ),
    ],
  );
}
