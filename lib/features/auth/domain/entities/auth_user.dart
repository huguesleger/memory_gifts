import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

sealed class SignInMethod {
  const SignInMethod();
}

final class GoogleSignInMethod extends SignInMethod {
  const GoogleSignInMethod();
}

final class PasswordSignInMethod extends SignInMethod {
  const PasswordSignInMethod();
}

class AuthUser extends Equatable {
  const AuthUser({
    required this.uid,
    required this.email,
    required this.displayName,
    required this.photoUrl,
    this.signInMethod = const PasswordSignInMethod(),
  });

  final String uid;
  final Option<String> email;
  final Option<String> displayName;
  final Option<String> photoUrl;
  final SignInMethod signInMethod;

  @override
  List<Object?> get props => [
    uid,
    email,
    displayName,
    photoUrl,
    signInMethod.runtimeType,
  ];
}
