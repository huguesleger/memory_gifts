import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/auth/domain/repository/auth_repository.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/cubit/forgot_password_state.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late _MockAuthRepository repository;

  setUp(() => repository = _MockAuthRepository());

  testWidgets('après l’envoi, le renvoi est bloqué 30 secondes', (
    tester,
  ) async {
    when(
      () => repository.sendPasswordResetEmail(email: any(named: 'email')),
    ).thenReturn(TaskEither.right(unit));
    final cubit = ForgotPasswordCubit(authRepository: repository);

    await cubit.send('prenom@exemple.fr');
    final sent = cubit.state as ForgotPasswordSent;
    expect(sent.secondsLeft, ForgotPasswordCubit.resendDelay);
    expect(sent.canResend, isFalse);

    await tester.pump(const Duration(seconds: 10));
    expect((cubit.state as ForgotPasswordSent).secondsLeft, 20);

    await tester.pump(const Duration(seconds: 20));
    expect((cubit.state as ForgotPasswordSent).canResend, isTrue);

    await cubit.close();
  });

  testWidgets('un échec reste sur le formulaire avec l’erreur', (tester) async {
    when(
      () => repository.sendPasswordResetEmail(email: any(named: 'email')),
    ).thenReturn(TaskEither.left(const NetworkFailure('offline')));
    final cubit = ForgotPasswordCubit(authRepository: repository);

    await cubit.send('prenom@exemple.fr');
    expect(cubit.state, isA<ForgotPasswordEditing>());
    expect(cubit.state.failure.isSome(), isTrue);
    expect(cubit.state.isSubmitting, isFalse);

    await cubit.close();
  });
}
