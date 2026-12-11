import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';
import 'package:memory_gifts/features/auth/domain/repository/auth_repository.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/profile/domain/repository/profile_repository.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_state.dart';

class SessionCubit extends SafeCubit<SessionState> {
  SessionCubit({
    required AuthRepository authRepository,
    required ProfileRepository profileRepository,
  })  : _authRepository = authRepository,
        _profileRepository = profileRepository,
        super(const SessionLoading());

  final AuthRepository _authRepository;
  final ProfileRepository _profileRepository;
  Option<StreamSubscription<Option<AuthUser>>> _authSubscription =
      const None();
  Option<StreamSubscription<SessionState>> _profileSubscription = const None();

  void start() => _authSubscription = Some(
        _authRepository.watchAuthUser().listen(_onAuthUser),
      );

  void _onAuthUser(Option<AuthUser> authUser) {
    _cancelProfile();
    authUser.match(
      () => emit(const SessionSignedOut()),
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

  SessionState _stateForUser(AppUser user) =>
      user.groupIds.isEmpty ? SessionNeedsGroup(user) : SessionReady(user);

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
