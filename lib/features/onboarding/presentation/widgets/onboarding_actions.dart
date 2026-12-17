import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/auth/presentation/register/register_page_route.dart';
import 'package:memory_gifts/features/auth/presentation/sign_in/sign_in_page_route.dart';
import 'package:memory_gifts/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:memory_gifts/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:memory_gifts/features/onboarding/presentation/model/onboarding_slide.dart';

class OnboardingActions extends StatelessWidget {
  const OnboardingActions({super.key, required this.controller});

  static const Duration _duration = Duration(milliseconds: 350);
  static const Curve _curve = Curves.easeOutCubic;

  final PageController controller;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) => Column(
          children: [
            AppButton.light(
              label: state.isLast ? t.onboarding.register : t.onboarding.next,
              onPressed: Some(
                state.isLast
                    ? () => pushPage(context, const RegisterPageRoute())
                    : () => controller.nextPage(
                        duration: _duration,
                        curve: _curve,
                      ),
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            AppButton.ghostLight(
              label: state.isLast ? t.onboarding.signIn : t.onboarding.skip,
              onPressed: Some(
                state.isLast
                    ? () => pushPage(context, const SignInPageRoute())
                    : () => controller.animateToPage(
                        OnboardingSlide.all.length - 1,
                        duration: _duration,
                        curve: _curve,
                      ),
              ),
            ),
          ],
        ),
      );
}
