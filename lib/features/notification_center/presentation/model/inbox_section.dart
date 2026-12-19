import 'package:equatable/equatable.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';

sealed class InboxPeriod {
  const InboxPeriod();

  String get label => switch (this) {
    TodayPeriod() => t.notificationCenter.today,
    ThisWeekPeriod() => t.notificationCenter.thisWeek,
    EarlierPeriod() => t.notificationCenter.earlier,
  };
}

final class TodayPeriod extends InboxPeriod {
  const TodayPeriod();
}

final class ThisWeekPeriod extends InboxPeriod {
  const ThisWeekPeriod();
}

final class EarlierPeriod extends InboxPeriod {
  const EarlierPeriod();
}

class InboxSection extends Equatable {
  const InboxSection({required this.period, required this.notifications});

  final InboxPeriod period;
  final List<AppNotification> notifications;

  @override
  List<Object?> get props => [period.runtimeType, notifications];
}

DateTime _day(DateTime date) => DateTime(date.year, date.month, date.day);

int daysAgo(DateTime date, DateTime now) =>
    _day(now).difference(_day(date)).inHours ~/ 24;

InboxPeriod periodOf(DateTime date, DateTime now) =>
    switch (daysAgo(date, now)) {
      <= 0 => const TodayPeriod(),
      < 7 => const ThisWeekPeriod(),
      _ => const EarlierPeriod(),
    };

List<InboxSection> inboxSections(
  List<AppNotification> notifications,
  DateTime now,
) => const <InboxPeriod>[TodayPeriod(), ThisWeekPeriod(), EarlierPeriod()]
    .map(
      (period) => InboxSection(
        period: period,
        notifications: notifications
            .where(
              (n) =>
                  periodOf(n.createdAt, now).runtimeType == period.runtimeType,
            )
            .toList(),
      ),
    )
    .where((section) => section.notifications.isNotEmpty)
    .toList();

String timeLabel(DateTime date, DateTime now) {
  final texts = t.notificationCenter;
  return switch (daysAgo(date, now)) {
    <= 0 => '${date.hour}:${date.minute.toString().padLeft(2, '0')}',
    1 => texts.yesterday,
    < 7 => texts.weekdaysShort[date.weekday - 1],
    _ => texts.dateOf(day: date.day, month: texts.monthsShort[date.month - 1]),
  };
}
