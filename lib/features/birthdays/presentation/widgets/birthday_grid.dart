import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class BirthdayGrid extends StatelessWidget {
  const BirthdayGrid({super.key, required this.tiles});

  final List<Widget> tiles;

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.m - 4,
    children: [
      for (var index = 0; index < tiles.length; index += 2)
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.m - 4,
            children: [
              Expanded(child: tiles[index]),
              Expanded(
                child: index + 1 < tiles.length
                    ? tiles[index + 1]
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
    ],
  );
}
