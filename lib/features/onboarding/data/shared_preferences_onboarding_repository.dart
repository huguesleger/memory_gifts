import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/onboarding/domain/repository/onboarding_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesOnboardingRepository implements OnboardingRepository {
  SharedPreferencesOnboardingRepository()
    : this.using(SharedPreferencesAsync());

  SharedPreferencesOnboardingRepository.using(this._preferences);

  static const String _seenKey = 'onboarding_seen';

  final SharedPreferencesAsync _preferences;

  @override
  TaskEither<Failure, bool> hasSeenOnboarding() => TaskEither.tryCatch(
    () async => Option.fromNullable(
      await _preferences.getBool(_seenKey),
    ).getOrElse(() => false),
    (error, _) => UnexpectedFailure(error.toString()),
  );

  @override
  TaskEither<Failure, Unit> markOnboardingSeen() =>
      TaskEither.tryCatch(() async {
        await _preferences.setBool(_seenKey, true);
        return unit;
      }, (error, _) => UnexpectedFailure(error.toString()));
}
