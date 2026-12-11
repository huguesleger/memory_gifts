import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_state.dart';
import 'package:memory_gifts/features/auth/presentation/sign_in/sign_in_screen.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_failure_listener.dart';

class SignInPageRoute extends StatelessWidget {
  const SignInPageRoute({super.key});

  @override
  Widget build(BuildContext context) => AuthFailureListener(
        child: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) =>
              SignInScreen(isLoading: state is AuthSubmitting),
        ),
      );
}
