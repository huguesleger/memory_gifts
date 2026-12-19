import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

sealed class SessionState {
  const SessionState();
}

class SessionLoading extends SessionState {
  const SessionLoading();
}

class SessionNeedsOnboarding extends SessionState {
  const SessionNeedsOnboarding();
}

class SessionSignedOut extends SessionState {
  const SessionSignedOut();
}

class SessionNeedsProfile extends SessionState {
  const SessionNeedsProfile(this.authUser);

  final AuthUser authUser;
}

class SessionNeedsGroup extends SessionState {
  const SessionNeedsGroup(this.user);

  final AppUser user;
}

class SessionGroupJoined extends SessionState {
  const SessionGroupJoined(this.user);

  final AppUser user;
}

class SessionNeedsNotifications extends SessionState {
  const SessionNeedsNotifications(this.user);

  final AppUser user;
}

class SessionReady extends SessionState {
  const SessionReady(this.user);

  final AppUser user;
}

class SessionFailed extends SessionState {
  const SessionFailed(this.failure);

  final Failure failure;
}
