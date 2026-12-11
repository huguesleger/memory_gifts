import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_state.dart';

class AuthFailureListener extends StatelessWidget {
  const AuthFailureListener({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => BlocListener<AuthCubit, AuthState>(
        listenWhen: (_, current) => current is AuthFailed,
        listener: (context, state) => switch (state) {
          AuthFailed(:final failure) => showFailure(context, failure),
          AuthIdle() || AuthSubmitting() || AuthResetEmailSent() => null,
        },
        child: child,
      );
}
