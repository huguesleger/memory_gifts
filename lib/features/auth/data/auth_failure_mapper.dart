import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_mapper.dart';

Failure mapAuthError(Object error) => switch (error) {
      FirebaseAuthException(:final code) => _mapAuthCode(code, '$error'),
      GoogleSignInException(code: GoogleSignInExceptionCode.canceled) =>
        AuthCancelledFailure('$error'),
      GoogleSignInException() => AuthProviderFailure('$error'),
      Object() => mapError(error),
    };

Failure _mapAuthCode(String code, String message) => switch (code) {
      'invalid-credential' ||
      'wrong-password' ||
      'user-not-found' =>
        AuthInvalidCredentialsFailure(message),
      'invalid-email' => AuthInvalidEmailFailure(message),
      'user-disabled' => AuthUserDisabledFailure(message),
      'email-already-in-use' => AuthEmailAlreadyInUseFailure(message),
      'account-exists-with-different-credential' =>
        AuthAccountExistsWithDifferentCredentialFailure(message),
      'weak-password' => AuthWeakPasswordFailure(message),
      'too-many-requests' => AuthTooManyRequestsFailure(message),
      'network-request-failed' => NetworkFailure(message),
      _ => UnexpectedFailure(message),
    };
