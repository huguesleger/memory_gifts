import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:memory_gifts/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:memory_gifts/features/onboarding/presentation/model/onboarding_slide.dart';

class OnboardingTexts extends StatelessWidget {
  const OnboardingTexts({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) => Stack(
          alignment: Alignment.topCenter,
          children: OnboardingSlide.all
              .asMap()
              .entries
              .map(
                (entry) => AnimatedOpacity(
                  duration: const Duration(milliseconds: 250),
                  opacity: entry.key == state.index ? 1 : 0,
                  child: _SlideText(slide: entry.value),
                ),
              )
              .toList(),
        ),
      );
}

class _SlideText extends StatelessWidget {
  const _SlideText({required this.slide});

  final OnboardingSlide slide;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        slide.title,
        textAlign: TextAlign.center,
        style: GoogleFonts.outfit(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.white,
          height: 1.15,
        ),
      ),
      const SizedBox(height: AppSpacing.m),
      Text(
        slide.body,
        textAlign: TextAlign.center,
        style: GoogleFonts.inter(
          fontSize: 16,
          color: AppColors.white.withValues(alpha: 0.85),
          height: 1.45,
        ),
      ),
    ],
  );
}
