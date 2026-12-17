import 'package:memory_gifts/features/onboarding/presentation/model/onboarding_slide.dart';

class OnboardingState {
  const OnboardingState(this.index);

  final int index;

  bool get isLast => index == OnboardingSlide.all.length - 1;
}
