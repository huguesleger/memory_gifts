import 'package:equatable/equatable.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

sealed class BirthdayEntry extends Equatable {
  const BirthdayEntry({required this.date, required this.daysLeft});

  final DateTime date;
  final int daysLeft;
}

final class PersonEntry extends BirthdayEntry {
  const PersonEntry({
    required super.date,
    required super.daysLeft,
    required this.person,
    required this.isMe,
    required this.ideaCount,
    required this.available,
    required this.reservedByMe,
  });

  final Person person;
  final bool isMe;
  final int ideaCount;
  final int available;
  final bool reservedByMe;

  @override
  List<Object?> get props => [
    date,
    daysLeft,
    person,
    isMe,
    ideaCount,
    available,
    reservedByMe,
  ];
}

final class ChristmasEntry extends BirthdayEntry {
  const ChristmasEntry({
    required super.date,
    required super.daysLeft,
    required this.covered,
    required this.total,
  });

  final int covered;
  final int total;

  @override
  List<Object?> get props => [date, daysLeft, covered, total];
}

class MonthCount extends Equatable {
  const MonthCount({required this.month, required this.count});

  final int month;
  final int count;

  @override
  List<Object?> get props => [month, count];
}
