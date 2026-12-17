import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:memory_gifts/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:memory_gifts/features/onboarding/presentation/model/onboarding_slide.dart';

class OnboardingPageIndicator extends StatelessWidget {
  const OnboardingPageIndicator({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            OnboardingSlide.all.length,
            (index) => _Dot(isActive: index == state.index),
          ),
        ),
      );
}

class _Dot extends StatelessWidget {
  const _Dot({required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 250),
    curve: Curves.easeOutCubic,
    margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
    width: isActive ? 26 : 8,
    height: 8,
    decoration: BoxDecoration(
      color: isActive
          ? AppColors.white
          : AppColors.white.withValues(alpha: 0.45),
      borderRadius: AppRadius.pillBorder,
    ),
  );
}
