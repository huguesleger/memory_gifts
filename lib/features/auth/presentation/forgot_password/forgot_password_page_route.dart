import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_state.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/forgot_password_screen.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_failure_listener.dart';

class ForgotPasswordPageRoute extends StatelessWidget {
  const ForgotPasswordPageRoute({super.key});

  @override
  Widget build(BuildContext context) => AuthFailureListener(
        child: BlocConsumer<AuthCubit, AuthState>(
          listenWhen: (_, current) => current is AuthResetEmailSent,
          listener: (context, _) {
            showMessage(context, t.auth.forgotPassword.sent);
            context.read<AuthCubit>().reset();
            Navigator.of(context).pop();
          },
          builder: (context, state) =>
              ForgotPasswordScreen(isLoading: state is AuthSubmitting),
        ),
      );
}
