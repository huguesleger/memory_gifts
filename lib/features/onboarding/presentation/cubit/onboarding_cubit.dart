import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/onboarding/domain/repository/onboarding_repository.dart';
import 'package:memory_gifts/features/onboarding/presentation/cubit/onboarding_state.dart';

class OnboardingCubit extends SafeCubit<OnboardingState> {
  OnboardingCubit({required OnboardingRepository onboardingRepository})
    : _onboardingRepository = onboardingRepository,
      super(const OnboardingState(0));

  final OnboardingRepository _onboardingRepository;

  void pageChanged(int index) {
    emit(OnboardingState(index));
    if (state.isLast) _onboardingRepository.markOnboardingSeen().run();
  }
}
