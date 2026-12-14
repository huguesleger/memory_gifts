import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';

sealed class ForgotPasswordState {
  const ForgotPasswordState({
    this.isSubmitting = false,
    this.failure = const None(),
  });

  final bool isSubmitting;
  final Option<Failure> failure;

  ForgotPasswordState copyWith({
    required bool isSubmitting,
    required Option<Failure> failure,
  }) => switch (this) {
    ForgotPasswordEditing() => ForgotPasswordEditing(
      isSubmitting: isSubmitting,
      failure: failure,
    ),
    ForgotPasswordSent(:final email, :final secondsLeft) => ForgotPasswordSent(
      email: email,
      secondsLeft: secondsLeft,
      isSubmitting: isSubmitting,
      failure: failure,
    ),
  };
}

class ForgotPasswordEditing extends ForgotPasswordState {
  const ForgotPasswordEditing({super.isSubmitting, super.failure});
}

class ForgotPasswordSent extends ForgotPasswordState {
  const ForgotPasswordSent({
    required this.email,
    required this.secondsLeft,
    super.isSubmitting,
    super.failure,
  });

  final String email;
  final int secondsLeft;

  bool get canResend => secondsLeft == 0 && !isSubmitting;
}
