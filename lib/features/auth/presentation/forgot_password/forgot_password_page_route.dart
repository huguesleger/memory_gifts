import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/features/auth/domain/repository/auth_repository.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/cubit/forgot_password_cubit.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/cubit/forgot_password_state.dart';
import 'package:memory_gifts/features/auth/presentation/forgot_password/forgot_password_screen.dart';

class ForgotPasswordPageRoute extends StatelessWidget {
  const ForgotPasswordPageRoute({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) =>
        ForgotPasswordCubit(authRepository: context.read<AuthRepository>()),
    child: BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
      listenWhen: (_, current) => current.failure.isSome(),
      listener: (context, state) =>
          state.failure.map((failure) => showFailure(context, failure)),
      builder: (context, state) => ForgotPasswordScreen(state: state),
    ),
  );
}
