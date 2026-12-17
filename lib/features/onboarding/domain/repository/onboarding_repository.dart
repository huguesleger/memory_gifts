import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';

abstract class OnboardingRepository {
  TaskEither<Failure, bool> hasSeenOnboarding();

  TaskEither<Failure, Unit> markOnboardingSeen();
}
