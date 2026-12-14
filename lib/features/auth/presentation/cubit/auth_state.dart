import 'package:memory_gifts/core/failures/failure.dart';

sealed class AuthState {
  const AuthState();
}

class AuthIdle extends AuthState {
  const AuthIdle();
}

class AuthSubmitting extends AuthState {
  const AuthSubmitting();
}

class AuthFailed extends AuthState {
  const AuthFailed(this.failure);

  final Failure failure;
}
