import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/auth/domain/repository/auth_repository.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_state.dart';

class AuthCubit extends SafeCubit<AuthState> {
  AuthCubit({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(const AuthIdle());

  final AuthRepository _authRepository;

  void _submit(TaskEither<Failure, Unit> action, AuthState onSuccess) {
    emit(const AuthSubmitting());
    action
        .match(
          (failure) => failure is AuthCancelledFailure
              ? const AuthIdle()
              : AuthFailed(failure),
          (_) => onSuccess,
        )
        .map(emit)
        .run();
  }

  void signIn({required String email, required String password}) => _submit(
        _authRepository.signInWithEmailAndPassword(
          email: email,
          password: password,
        ),
        const AuthIdle(),
      );

  void register({required String email, required String password}) => _submit(
        _authRepository.registerWithEmailAndPassword(
          email: email,
          password: password,
        ),
        const AuthIdle(),
      );

  void signInWithGoogle() =>
      _submit(_authRepository.signInWithGoogle(), const AuthIdle());

  void sendPasswordReset({required String email}) => _submit(
        _authRepository.sendPasswordResetEmail(email: email),
        const AuthResetEmailSent(),
      );

  void reset() => emit(const AuthIdle());
}
