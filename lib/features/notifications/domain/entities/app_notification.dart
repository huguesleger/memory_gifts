import 'package:equatable/equatable.dart';

sealed class NotificationKind {
  const NotificationKind();
}

final class ReservedKind extends NotificationKind {
  const ReservedKind();
}

final class ReleasedKind extends NotificationKind {
  const ReleasedKind();
}

final class UnboughtKind extends NotificationKind {
  const UnboughtKind();
}

final class BirthdayKind extends NotificationKind {
  const BirthdayKind();
}

final class ChristmasKind extends NotificationKind {
  const ChristmasKind();
}

final class MemberJoinedKind extends NotificationKind {
  const MemberJoinedKind();
}

sealed class NotificationTarget extends Equatable {
  const NotificationTarget();

  @override
  List<Object?> get props => [];
}

final class GiftTarget extends NotificationTarget {
  const GiftTarget(this.giftId);

  final String giftId;

  @override
  List<Object?> get props => [giftId];
}

final class PersonTarget extends NotificationTarget {
  const PersonTarget(this.personId);

  final String personId;

  @override
  List<Object?> get props => [personId];
}

final class NoTarget extends NotificationTarget {
  const NoTarget();
}

class PushMessage extends Equatable {
  const PushMessage({
    required this.kind,
    required this.title,
    required this.body,
    required this.target,
  });

  final NotificationKind kind;
  final String title;
  final String body;
  final NotificationTarget target;

  @override
  List<Object?> get props => [kind.runtimeType, title, body, target];
}

class AppNotification extends Equatable {
  const AppNotification({
    required this.id,
    required this.message,
    required this.read,
    required this.createdAt,
  });

  final String id;
  final PushMessage message;
  final bool read;
  final DateTime createdAt;

  @override
  List<Object?> get props => [id, message, read, createdAt];
}
