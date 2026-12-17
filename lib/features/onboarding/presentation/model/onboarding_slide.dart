import 'package:memory_gifts/core/i18n/translations.g.dart';

sealed class OnboardingSlide {
  const OnboardingSlide();

  static const List<OnboardingSlide> all = [
    IdeaSlide(),
    SurpriseSlide(),
    NoDuplicateSlide(),
  ];

  String get illustration => switch (this) {
    IdeaSlide() => 'assets/illustrations/onboarding_idea.png',
    SurpriseSlide() => 'assets/illustrations/onboarding_surprise.png',
    NoDuplicateSlide() => 'assets/illustrations/onboarding_no_duplicate.png',
  };

  String get title => switch (this) {
    IdeaSlide() => t.onboarding.idea.title,
    SurpriseSlide() => t.onboarding.surprise.title,
    NoDuplicateSlide() => t.onboarding.noDuplicate.title,
  };

  String get body => switch (this) {
    IdeaSlide() => t.onboarding.idea.body,
    SurpriseSlide() => t.onboarding.surprise.body,
    NoDuplicateSlide() => t.onboarding.noDuplicate.body,
  };
}

final class IdeaSlide extends OnboardingSlide {
  const IdeaSlide();
}

final class SurpriseSlide extends OnboardingSlide {
  const SurpriseSlide();
}

final class NoDuplicateSlide extends OnboardingSlide {
  const NoDuplicateSlide();
}
