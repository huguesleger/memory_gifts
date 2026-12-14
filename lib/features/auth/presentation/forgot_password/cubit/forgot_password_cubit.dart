import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/auth/domain/repository/auth_repository.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/cubit/forgot_password_state.dart';

class ForgotPasswordCubit extends SafeCubit<ForgotPasswordState> {
  ForgotPasswordCubit({required AuthRepository authRepository})
    : _authRepository = authRepository,
      super(const ForgotPasswordEditing());

  static const int resendDelay = 30;

  final AuthRepository _authRepository;
  Option<Timer> _countdown = const None();

  Future<Unit> send(String email) async {
    emit(state.copyWith(isSubmitting: true, failure: const None()));
    await _authRepository
        .sendPasswordResetEmail(email: email)
        .match(
          (failure) =>
              state.copyWith(isSubmitting: false, failure: Some(failure)),
          (_) => ForgotPasswordSent(email: email, secondsLeft: resendDelay),
        )
        .map(emit)
        .run();
    return _startCountdown();
  }

  Unit _startCountdown() {
    _stopCountdown();
    _countdown = switch (state) {
      ForgotPasswordSent(:final secondsLeft) when secondsLeft > 0 => Some(
        Timer.periodic(const Duration(seconds: 1), (_) => _tick()),
      ),
      ForgotPasswordSent() || ForgotPasswordEditing() => const None(),
    };
    return unit;
  }

  void _tick() => switch (state) {
    ForgotPasswordSent(:final email, :final secondsLeft) when secondsLeft > 1 =>
      emit(ForgotPasswordSent(email: email, secondsLeft: secondsLeft - 1)),
    ForgotPasswordSent(:final email) => _finishCountdown(email),
    ForgotPasswordEditing() => _stopCountdown(),
  };

  void _finishCountdown(String email) {
    _stopCountdown();
    emit(ForgotPasswordSent(email: email, secondsLeft: 0));
  }

  void _stopCountdown() {
    _countdown.map((timer) => timer.cancel());
    _countdown = const None();
  }

  @override
  Future<void> close() {
    _stopCountdown();
    return super.close();
  }
}
