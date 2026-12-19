import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

class ScreenTitle extends StatelessWidget {
  const ScreenTitle({
    super.key,
    required this.title,
    this.subtitle = const None(),
  });

  final String title;
  final Option<String> subtitle;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: AppTypo.displayTitle.copyWith(fontSize: 32)),
      ...subtitle.match(
        () => const <Widget>[],
        (text) => [
          const SizedBox(height: AppSpacing.xs),
          Text(text, style: AppTypo.body.copyWith(fontSize: 16)),
        ],
      ),
    ],
  );
}
