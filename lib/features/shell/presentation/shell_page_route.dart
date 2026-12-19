import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/shell_cubit.dart';
import 'package:memory_gifts/features/shell/presentation/shell_screen.dart';

class ShellPageRoute extends StatelessWidget {
  const ShellPageRoute({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => ShellCubit(),
    child: BlocBuilder<ShellCubit, AppTab>(
      builder: (context, tab) => ShellScreen(user: user, tab: tab),
    ),
  );
}
