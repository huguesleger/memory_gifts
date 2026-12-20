import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/widgets/error/error_page.dart';
import 'package:memory_gifts/features/notification_center/presentation/cubit/inbox_cubit.dart';
import 'package:memory_gifts/features/notification_center/presentation/cubit/inbox_state.dart';
import 'package:memory_gifts/features/notification_center/presentation/notification_center_screen.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class NotificationCenterPageRoute extends StatelessWidget {
  const NotificationCenterPageRoute({
    super.key,
    required this.user,
    required this.cubit,
  });

  final AppUser user;
  final InboxCubit cubit;

  @override
  Widget build(BuildContext context) => BlocProvider.value(
    value: cubit,
    child: BlocBuilder<InboxCubit, InboxState>(
      builder: (context, state) => switch (state) {
        InboxFailed(:final failure) => ErrorPage(
          failure: failure,
          onRetry: cubit.retry,
        ),
        InboxLoading() ||
        InboxLoaded() => NotificationCenterScreen(user: user, state: state),
      },
    ),
  );
}
