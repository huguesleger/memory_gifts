import 'package:flutter_test/flutter_test.dart';
import 'package:memory_gifts/features/notification_center/presentation/model/inbox_section.dart';
import 'package:memory_gifts/features/notifications/domain/entities/app_notification.dart';

AppNotification _at(String id, DateTime date) => AppNotification(
  id: id,
  message: const PushMessage(
    kind: ReservedKind(),
    title: 'Papa a réservé un cadeau',
    body: 'Lego Duplo pour Sacha',
    target: GiftTarget('g1'),
  ),
  read: false,
  createdAt: date,
);

void main() {
  final now = DateTime(2026, 12, 15, 10);

  test('libellé : heure, hier, jour de la semaine, puis date', () {
    expect(timeLabel(DateTime(2026, 12, 15, 9, 5), now), '9:05');
    expect(timeLabel(DateTime(2026, 12, 14, 22), now), 'Hier');
    expect(timeLabel(DateTime(2026, 12, 9, 8), now), 'Mer.');
    expect(timeLabel(DateTime(2026, 11, 25, 9), now), '25 nov.');
  });

  test('regroupe en aujourd’hui, cette semaine et plus tôt', () {
    final sections = inboxSections([
      _at('a', DateTime(2026, 12, 15, 9)),
      _at('b', DateTime(2026, 12, 14, 9)),
      _at('c', DateTime(2026, 11, 25, 9)),
    ], now);
    expect(sections.map((s) => s.period.runtimeType), [
      TodayPeriod,
      ThisWeekPeriod,
      EarlierPeriod,
    ]);
    expect(sections.map((s) => s.notifications.single.id), ['a', 'b', 'c']);
  });

  test('ignore les sections vides', () {
    expect(inboxSections([_at('a', DateTime(2026, 12, 15, 8))], now).length, 1);
  });
}
