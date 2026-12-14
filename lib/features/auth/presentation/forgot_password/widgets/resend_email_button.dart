import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/cubit/forgot_password_state.dart';

class ResendEmailButton extends StatelessWidget {
  const ResendEmailButton({super.key, required this.state});

  final ForgotPasswordSent state;

  String get _countdown =>
      '${state.secondsLeft ~/ 60}:${(state.secondsLeft % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) => AppButton.primary(
    label: state.secondsLeft > 0
        ? t.auth.forgotPassword.sent.resendIn(time: _countdown)
        : t.auth.forgotPassword.sent.resend,
    onPressed: state.canResend
        ? Some(() => context.read<ForgotPasswordCubit>().send(state.email))
        : const None(),
  );
}
