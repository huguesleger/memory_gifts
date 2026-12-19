import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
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
    required this.age,
    required this.available,
    required this.reserved,
    required this.wishes,
  });

  final Person person;
  final bool isMe;
  final Option<int> age;
  final int available;
  final int reserved;
  final int wishes;

  @override
  List<Object?> get props => [
    date,
    daysLeft,
    person,
    isMe,
    age,
    available,
    reserved,
    wishes,
  ];
}

final class ChristmasEntry extends BirthdayEntry {
  const ChristmasEntry({
    required super.date,
    required super.daysLeft,
    required this.available,
  });

  final int available;

  @override
  List<Object?> get props => [date, daysLeft, available];
}

class MonthSection extends Equatable {
  const MonthSection({required this.month, required this.entries});

  final int month;
  final List<BirthdayEntry> entries;

  @override
  List<Object?> get props => [month, entries];
}
