import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';
import 'package:memory_gifts/features/auth/domain/repository/auth_repository.dart';
import 'package:memory_gifts/features/notifications/domain/repository/notification_repository.dart';
import 'package:memory_gifts/features/onboarding/domain/repository/onboarding_repository.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/profile/domain/repository/profile_repository.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_state.dart';

class SessionCubit extends SafeCubit<SessionState> {
  SessionCubit({
    required AuthRepository authRepository,
    required ProfileRepository profileRepository,
    required OnboardingRepository onboardingRepository,
    required NotificationRepository notificationRepository,
  }) : _authRepository = authRepository,
       _profileRepository = profileRepository,
       _onboardingRepository = onboardingRepository,
       _notificationRepository = notificationRepository,
       super(const SessionLoading());

  final AuthRepository _authRepository;
  final ProfileRepository _profileRepository;
  final OnboardingRepository _onboardingRepository;
  final NotificationRepository _notificationRepository;
  Option<StreamSubscription<Option<AuthUser>>> _authSubscription = const None();
  Option<StreamSubscription<SessionState>> _profileSubscription = const None();
  bool _groupSetupSkipped = false;
  Option<String> _tokenSyncedUid = const None();

  void start() => _authSubscription = Some(
    _authRepository.watchAuthUser().listen(_onAuthUser),
  );

  Future<Unit> retry() async {
    _cancelProfile();
    await _authSubscription.match(
      () async {},
      (subscription) => subscription.cancel(),
    );
    emit(const SessionLoading());
    start();
    return unit;
  }

  void _onAuthUser(Option<AuthUser> authUser) {
    _cancelProfile();
    authUser.match(
      _onSignedOut,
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
            .listen(_onProfileState),
      ),
    );
  }

  void _onSignedOut() {
    _groupSetupSkipped = false;
    _tokenSyncedUid = const None();
    _emitSignedOut();
  }

  void _onProfileState(SessionState next) {
    emit(next);
    _userOf(
      next,
    ).filter((user) => _tokenSyncedUid != Some(user.uid)).map(_syncToken);
  }

  void _syncToken(AppUser user) {
    _tokenSyncedUid = Some(user.uid);
    _notificationRepository.syncToken(user.uid).run();
  }

  Option<AppUser> get user => _userOf(state);

  Option<AppUser> _userOf(SessionState state) => switch (state) {
    SessionNeedsGroup(:final user) ||
    SessionGroupJoined(:final user) ||
    SessionNeedsNotifications(:final user) ||
    SessionReady(:final user) => Some(user),
    SessionLoading() ||
    SessionNeedsOnboarding() ||
    SessionSignedOut() ||
    SessionNeedsProfile() ||
    SessionFailed() => const None(),
  };

  void _emitSignedOut() => _onboardingRepository
      .hasSeenOnboarding()
      .match(
        (_) => const SessionSignedOut(),
        (seen) =>
            seen ? const SessionSignedOut() : const SessionNeedsOnboarding(),
      )
      .map(emit)
      .run();

  SessionState _stateForUser(AppUser user) => switch (state) {
    SessionNeedsNotifications() => SessionNeedsNotifications(user),
    SessionNeedsGroup() || SessionGroupJoined() =>
      user.groupIds.isEmpty
          ? SessionNeedsGroup(user)
          : SessionGroupJoined(user),
    SessionLoading() ||
    SessionNeedsOnboarding() ||
    SessionSignedOut() ||
    SessionNeedsProfile() ||
    SessionReady() ||
    SessionFailed() =>
      user.groupIds.isEmpty && !_groupSetupSkipped
          ? SessionNeedsGroup(user)
          : SessionReady(user),
  };

  void skipGroupSetup() {
    _groupSetupSkipped = true;
    finishGroupSetup();
  }

  void finishGroupSetup() => switch (state) {
    SessionNeedsGroup(:final user) ||
    SessionGroupJoined(:final user) => emit(SessionNeedsNotifications(user)),
    SessionLoading() ||
    SessionNeedsOnboarding() ||
    SessionSignedOut() ||
    SessionNeedsProfile() ||
    SessionNeedsNotifications() ||
    SessionReady() ||
    SessionFailed() => null,
  };

  void finishNotificationsSetup() => switch (state) {
    SessionNeedsNotifications(:final user) => emit(SessionReady(user)),
    SessionLoading() ||
    SessionNeedsOnboarding() ||
    SessionSignedOut() ||
    SessionNeedsProfile() ||
    SessionNeedsGroup() ||
    SessionGroupJoined() ||
    SessionReady() ||
    SessionFailed() => null,
  };

  void signOut() => _userOf(state)
      .match(
        () => TaskEither<Failure, Unit>.right(unit),
        (user) => _notificationRepository.unregisterToken(user.uid),
      )
      .orElse((_) => TaskEither.right(unit))
      .flatMap((_) => _authRepository.signOut())
      .run();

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
