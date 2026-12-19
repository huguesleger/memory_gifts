import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/features/family/presentation/notification_settings/cubit/notification_settings_cubit.dart';
import 'package:memory_gifts/features/family/presentation/notification_settings/notification_settings_screen.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_state.dart';

class NotificationSettingsPageRoute extends StatelessWidget {
  const NotificationSettingsPageRoute({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<SessionCubit, SessionState>(
    builder: (context, _) => context.read<SessionCubit>().user.match(
      () => const SizedBox.shrink(),
      (user) => BlocProvider(
        create: (context) => NotificationSettingsCubit(
          uid: user.uid,
          profileRepository: context.read(),
        ),
        child: BlocListener<NotificationSettingsCubit, Option<Failure>>(
          listener: (context, failure) =>
              failure.map((value) => showFailure(context, value)),
          child: NotificationSettingsScreen(user: user),
        ),
      ),
    ),
  );
}
