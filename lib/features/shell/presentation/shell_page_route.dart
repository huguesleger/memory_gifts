import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/notification_center/presentation/cubit/inbox_cubit.dart';
import 'package:memory_gifts/features/notification_center/presentation/push_listener.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/share/presentation/share_listener.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/app_tab.dart';
import 'package:memory_gifts/features/shell/presentation/cubit/shell_cubit.dart';
import 'package:memory_gifts/features/shell/presentation/open_tab.dart';
import 'package:memory_gifts/features/shell/presentation/shell_screen.dart';

class ShellPageRoute extends StatelessWidget {
  const ShellPageRoute({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => ShellCubit()),
      BlocProvider(
        create: (context) =>
            InboxCubit(uid: user.uid, inboxRepository: context.read())..start(),
      ),
    ],
    child: PushListener(
      key: appShellKey,
      user: user,
      child: ShareListener(
        user: user,
        child: BlocBuilder<ShellCubit, AppTab>(
          builder: (context, tab) => ShellScreen(user: user, tab: tab),
        ),
      ),
    ),
  );
}
