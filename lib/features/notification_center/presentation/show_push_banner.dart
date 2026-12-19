import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/notification_center/presentation/widgets/push_banner.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';
import 'package:toastification/toastification.dart';

Unit showPushBanner(PushMessage message, ValueChanged<PushMessage> onOpen) =>
    Option.fromNullable(appNavigatorKey.currentState?.overlay).match(
      () => unit,
      (overlay) {
        toastification.showCustom(
          overlayState: overlay,
          alignment: Alignment.topCenter,
          autoCloseDuration: const Duration(seconds: 5),
          builder: (context, item) => SafeArea(
            bottom: false,
            child: PushBanner(
              message: message,
              onOpen: () {
                toastification.dismiss(item);
                onOpen(message);
              },
            ),
          ),
        );
        return unit;
      },
    );
