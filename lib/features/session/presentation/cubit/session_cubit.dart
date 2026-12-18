import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';
import 'package:memory_gifts/features/auth/domain/repository/auth_repository.dart';
import 'package:memory_gifts/features/onboarding/domain/repository/onboarding_repository.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/profile/domain/repository/profile_repository.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_state.dart';

class SessionCubit extends SafeCubit<SessionState> {
  SessionCubit({
    required AuthRepository authRepository,
    required ProfileRepository profileRepository,
    required OnboardingRepository onboardingRepository,
  }) : _authRepository = authRepository,
       _profileRepository = profileRepository,
       _onboardingRepository = onboardingRepository,
       super(const SessionLoading());

  final AuthRepository _authRepository;
  final ProfileRepository _profileRepository;
  final OnboardingRepository _onboardingRepository;
  Option<StreamSubscription<Option<AuthUser>>> _authSubscription = const None();
  Option<StreamSubscription<SessionState>> _profileSubscription = const None();
  bool _groupSetupSkipped = false;

  void start() => _authSubscription = Some(
    _authRepository.watchAuthUser().listen(_onAuthUser),
  );

  void _onAuthUser(Option<AuthUser> authUser) {
    _cancelProfile();
    _groupSetupSkipped = false;
    authUser.match(
      _emitSignedOut,
      (authUser) => _profileSubscription = Some(
        _profileRepository
            .watchProfile(authUser.uid)
            .map(
              (result) => result.match(
                SessionFailed.new,
                (profile) => profile.match(
                  () => SessionNeedsProfile(authUser),
                  _stateForUser,
                ),
              ),
            )
            .listen(emit),
      ),
    );
  }

  void _emitSignedOut() => _onboardingRepository
      .hasSeenOnboarding()
      .match(
        (_) => const SessionSignedOut(),
        (seen) =>
            seen ? const SessionSignedOut() : const SessionNeedsOnboarding(),
      )
      .map(emit)
      .run();

  SessionState _stateForUser(AppUser user) => user.groupIds.isEmpty
      ? (_groupSetupSkipped ? SessionReady(user) : SessionNeedsGroup(user))
      : switch (state) {
          SessionNeedsGroup() ||
          SessionGroupJoined() => SessionGroupJoined(user),
          SessionLoading() ||
          SessionNeedsOnboarding() ||
          SessionSignedOut() ||
          SessionNeedsProfile() ||
          SessionReady() ||
          SessionFailed() => SessionReady(user),
        };

  void skipGroupSetup() {
    _groupSetupSkipped = true;
    finishGroupSetup();
  }

  void finishGroupSetup() => switch (state) {
    SessionNeedsGroup(:final user) ||
    SessionGroupJoined(:final user) => emit(SessionReady(user)),
    SessionLoading() ||
    SessionNeedsOnboarding() ||
    SessionSignedOut() ||
    SessionNeedsProfile() ||
    SessionReady() ||
    SessionFailed() => null,
  };

  void signOut() => _authRepository.signOut().run();

  void _cancelProfile() {
    _profileSubscription.map((subscription) => subscription.cancel());
    _profileSubscription = const None();
  }

  @override
  Future<void> close() async {
    _cancelProfile();
    await _authSubscription.match(
      () async {},
      (subscription) => subscription.cancel(),
    );
    return super.close();
  }
}
