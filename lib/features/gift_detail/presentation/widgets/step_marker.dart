import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

sealed class StepState {
  const StepState();
}

final class StepDone extends StepState {
  const StepDone();
}

final class StepCurrent extends StepState {
  const StepCurrent();
}

final class StepTodo extends StepState {
  const StepTodo();
}

class StepMarker extends StatelessWidget {
  const StepMarker({super.key, required this.state});

  final StepState state;

  @override
  Widget build(BuildContext context) {
    final isReached = state is! StepTodo;
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isReached ? AppColors.violet600 : AppColors.white,
        boxShadow: [
          if (state is StepCurrent)
            const BoxShadow(color: AppColors.violet100, spreadRadius: 5),
        ],
        border: Border.all(
          color: isReached
              ? AppColors.violet600
              : AppColors.violet300.withValues(alpha: 0.6),
          width: 2,
        ),
      ),
      child: switch (state) {
        StepDone() => const Icon(
          LucideIcons.check,
          size: 16,
          color: AppColors.white,
        ),
        StepCurrent() => Center(
          child: Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
        StepTodo() => const SizedBox.shrink(),
      },
    );
  }
}
