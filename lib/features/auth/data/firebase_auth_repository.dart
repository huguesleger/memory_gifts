import 'package:firebase_auth/firebase_auth.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/auth/data/auth_failure_mapper.dart';
import 'package:memory_gifts/features/auth/domain/entities/auth_user.dart';
import 'package:memory_gifts/features/auth/domain/repository/auth_repository.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository()
    : this.using(
        firebaseAuth: FirebaseAuth.instance,
        googleSignIn: GoogleSignIn.instance,
      );

  FirebaseAuthRepository.using({
    required FirebaseAuth firebaseAuth,
    required GoogleSignIn googleSignIn,
  }) : _firebaseAuth = firebaseAuth,
       _googleSignIn = googleSignIn;

  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  late final Future<void> _googleReady = _googleSignIn.initialize();

  TaskEither<Failure, Unit> _run(Future<Object?> Function() action) =>
      TaskEither.tryCatch(
        () async => action().then((_) => unit),
        (error, _) => mapAuthError(error),
      );

  @override
  Stream<Option<AuthUser>> watchAuthUser() => _firebaseAuth.userChanges().map(
    (user) => Option.fromNullable(user).map(_authUser),
  );

  @override
  Option<AuthUser> currentUser() =>
      Option.fromNullable(_firebaseAuth.currentUser).map(_authUser);

  AuthUser _authUser(User user) => AuthUser(
    uid: user.uid,
    email: Option.fromNullable(user.email),
    displayName: Option.fromNullable(user.displayName),
    photoUrl: Option.fromNullable(user.photoURL),
    signInMethod:
        user.providerData.any((info) => info.providerId == 'google.com')
        ? const GoogleSignInMethod()
        : const PasswordSignInMethod(),
  );

  @override
  TaskEither<Failure, Unit> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) => _run(
    () => _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    ),
  );

  @override
  TaskEither<Failure, Unit> registerWithEmailAndPassword({
    required String firstName,
    required String email,
    required String password,
  }) => _run(
    () => _firebaseAuth
        .createUserWithEmailAndPassword(email: email, password: password)
        .then(
          (credential) => Option.fromNullable(credential.user).match(
            () => Future.value(),
            (user) => user.updateDisplayName(firstName),
          ),
        ),
  );

  @override
  TaskEither<Failure, Unit> signInWithGoogle() => _run(() async {
    await _googleReady;
    final account = await _googleSignIn.authenticate();
    final credential = GoogleAuthProvider.credential(
      idToken: account.authentication.idToken,
    );
    return _firebaseAuth.signInWithCredential(credential);
  });

  @override
  TaskEither<Failure, Unit> sendPasswordResetEmail({required String email}) =>
      _run(() => _firebaseAuth.sendPasswordResetEmail(email: email));

  @override
  TaskEither<Failure, Unit> signOut() => _run(() async {
    await _googleReady;
    await _googleSignIn.signOut();
    return _firebaseAuth.signOut();
  });
}
