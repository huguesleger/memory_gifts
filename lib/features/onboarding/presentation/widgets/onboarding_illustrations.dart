import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:memory_gifts/features/onboarding/presentation/model/onboarding_slide.dart';

class OnboardingIllustrations extends StatelessWidget {
  const OnboardingIllustrations({super.key, required this.controller});

  final PageController controller;

  @override
  Widget build(BuildContext context) => PageView(
    controller: controller,
    onPageChanged: context.read<OnboardingCubit>().pageChanged,
    children: OnboardingSlide.all
        .map(
          (slide) => Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.m),
            child: Image.asset(
              slide.illustration,
              fit: BoxFit.contain,
              excludeFromSemantics: true,
            ),
          ),
        )
        .toList(),
  );
}
