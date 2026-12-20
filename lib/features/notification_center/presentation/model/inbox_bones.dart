import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';

List<AppNotification> inboxBones(DateTime now) => List.generate(
  3,
  (index) => AppNotification(
    id: 'bone-notification-$index',
    message: const PushMessage(
      kind: ReservedKind(),
      title: 'Titre de la notification',
      body: 'Le texte de la notification sur deux lignes',
      target: NoTarget(),
    ),
    read: true,
    createdAt: now,
  ),
);
