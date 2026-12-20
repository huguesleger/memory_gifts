import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/skeleton/skeleton_effect.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AppSkeletonizer extends StatelessWidget {
  const AppSkeletonizer({super.key, required this.enabled, required this.child})
    : isSliver = false;

  const AppSkeletonizer.sliver({
    super.key,
    required this.enabled,
    required this.child,
  }) : isSliver = true;

  final bool enabled;
  final Widget child;
  final bool isSliver;

  @override
  Widget build(BuildContext context) {
    final radius = TextBoneBorderRadius(AppRadius.chipBorder);
    return isSliver
        ? Skeletonizer.sliver(
            enabled: enabled,
            effect: SkeletonEffect.shimmer,
            ignorePointers: true,
            textBoneBorderRadius: radius,
            child: child,
          )
        : Skeletonizer(
            enabled: enabled,
            effect: SkeletonEffect.shimmer,
            ignorePointers: true,
            textBoneBorderRadius: radius,
            child: child,
          );
  }
}
