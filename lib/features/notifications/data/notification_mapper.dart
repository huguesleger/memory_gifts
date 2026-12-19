import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';

Option<NotificationKind> kindFrom(Object? raw) => switch (raw) {
  'reserved' => const Some(ReservedKind()),
  'released' => const Some(ReleasedKind()),
  'unbought' => const Some(UnboughtKind()),
  'birthday' => const Some(BirthdayKind()),
  'christmas' => const Some(ChristmasKind()),
  'memberJoined' => const Some(MemberJoinedKind()),
  _ => const None(),
};

NotificationTarget targetFrom(Object? type, Object? id) => switch ((type, id)) {
  ('gift', final String giftId) => GiftTarget(giftId),
  ('person', final String personId) => PersonTarget(personId),
  _ => const NoTarget(),
};

Option<PushMessage> pushMessageFrom({
  required Map<String, dynamic> data,
  required Object? title,
  required Object? body,
  required NotificationTarget target,
}) => kindFrom(data['kind']).map(
  (kind) => PushMessage(
    kind: kind,
    title: title is String ? title : '',
    body: body is String ? body : '',
    target: target,
  ),
);

Option<AppNotification> notificationFrom(
  DocumentSnapshot<Map<String, dynamic>> doc,
) {
  final data = doc.data() ?? const <String, dynamic>{};
  final target = data['target'] is Map ? data['target'] as Map : const {};
  final createdAt = data['createdAt'];
  return pushMessageFrom(
    data: data,
    title: data['title'],
    body: data['body'],
    target: targetFrom(target['type'], target['id']),
  ).map(
    (message) => AppNotification(
      id: doc.id,
      message: message,
      read: data['read'] == true,
      createdAt: createdAt is Timestamp ? createdAt.toDate() : DateTime.now(),
    ),
  );
}
