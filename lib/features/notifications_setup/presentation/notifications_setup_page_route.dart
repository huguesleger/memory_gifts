import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/notifications/domain/repository/notification_repository.dart';
import 'package:memory_gifts/features/notifications_setup/presentation/cubit/notifications_setup_cubit.dart';
import 'package:memory_gifts/features/notifications_setup/presentation/cubit/notifications_setup_state.dart';
import 'package:memory_gifts/features/notifications_setup/presentation/notifications_setup_screen.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';

class NotificationsSetupPageRoute extends StatelessWidget {
  const NotificationsSetupPageRoute({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => NotificationsSetupCubit(
      uid: user.uid,
      notificationRepository: context.read<NotificationRepository>(),
    ),
    child: BlocConsumer<NotificationsSetupCubit, NotificationsSetupState>(
      listenWhen: (_, current) => current is NotificationsSetupDone,
      listener: (context, _) =>
          context.read<SessionCubit>().finishNotificationsSetup(),
      builder: (context, state) => NotificationsSetupScreen(state: state),
    ),
  );
}
