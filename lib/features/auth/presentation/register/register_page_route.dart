import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/cubit/auth_state.dart';
import 'package:memory_gifts/features/auth/presentation/register/register_screen.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_failure_listener.dart';

class RegisterPageRoute extends StatelessWidget {
  const RegisterPageRoute({super.key});

  @override
  Widget build(BuildContext context) => AuthFailureListener(
        child: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) =>
              RegisterScreen(isLoading: state is AuthSubmitting),
        ),
      );
}
