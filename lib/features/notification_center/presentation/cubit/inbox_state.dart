import 'package:equatable/equatable.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';

sealed class InboxState extends Equatable {
  const InboxState();

  int get unreadCount => switch (this) {
    InboxLoaded(:final notifications) =>
      notifications.where((n) => !n.read).length,
    InboxLoading() || InboxFailed() => 0,
  };

  @override
  List<Object?> get props => [];
}

final class InboxLoading extends InboxState {
  const InboxLoading();
}

final class InboxLoaded extends InboxState {
  const InboxLoaded(this.notifications);

  final List<AppNotification> notifications;

  @override
  List<Object?> get props => [notifications];
}

final class InboxFailed extends InboxState {
  const InboxFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
