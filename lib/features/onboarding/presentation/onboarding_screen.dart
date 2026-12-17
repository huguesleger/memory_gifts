import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/logo/app_logo.dart';
import 'package:memory_gifts/features/onboarding/presentation/widgets/onboarding_actions.dart';
import 'package:memory_gifts/features/onboarding/presentation/widgets/onboarding_illustrations.dart';
import 'package:memory_gifts/features/onboarding/presentation/widgets/onboarding_page_indicator.dart';
import 'package:memory_gifts/features/onboarding/presentation/widgets/onboarding_texts.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.violet600,
    body: SafeArea(
      child: Padding(
        padding: AppSpacing.paddingAll,
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.l),
            const AppLogo(tone: LogoWhite(), height: 34),
            Expanded(child: OnboardingIllustrations(controller: _controller)),
            const OnboardingPageIndicator(),
            const SizedBox(height: AppSpacing.l),
            const OnboardingTexts(),
            const SizedBox(height: AppSpacing.xl),
            OnboardingActions(controller: _controller),
          ],
        ),
      ),
    ),
  );
}
