import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/notification_center/presentation/open_notification_target.dart';
import 'package:memory_gifts/features/notification_center/presentation/show_push_banner.dart';
import 'package:memory_gifts/features/notifications/domain/repository/notification_repository.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class PushListener extends StatefulWidget {
  const PushListener({super.key, required this.user, required this.child});

  final AppUser user;
  final Widget child;

  @override
  State<PushListener> createState() => _PushListenerState();
}

class _PushListenerState extends State<PushListener> {
  late final List<StreamSubscription<void>> _subscriptions;

  @override
  void initState() {
    super.initState();
    final repository = context.read<NotificationRepository>();
    _subscriptions = [
      repository.foregroundMessages.listen(
        (message) => showPushBanner(
          message,
          (opened) => openNotificationTarget(widget.user, opened.target),
        ),
      ),
      repository.openedTargets.listen(
        (target) => openNotificationTarget(widget.user, target),
      ),
    ];
    repository.initialTarget().run().then(
      (target) =>
          target.map((value) => openNotificationTarget(widget.user, value)),
    );
  }

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
