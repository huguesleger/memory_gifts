import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';

abstract class AuthRepository {
  Stream<Option<AuthUser>> watchAuthUser();

  Option<AuthUser> currentUser();

  TaskEither<Failure, Unit> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  TaskEither<Failure, Unit> registerWithEmailAndPassword({
    required String firstName,
    required String email,
    required String password,
  });

  TaskEither<Failure, Unit> signInWithGoogle();

  TaskEither<Failure, Unit> sendPasswordResetEmail({required String email});

  TaskEither<Failure, Unit> signOut();
}
