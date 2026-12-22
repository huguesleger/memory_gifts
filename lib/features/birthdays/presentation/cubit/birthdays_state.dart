import 'package:equatable/equatable.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/month_filter.dart';

sealed class BirthdaysState extends Equatable {
  const BirthdaysState();

  @override
  List<Object?> get props => [];
}

final class BirthdaysLoading extends BirthdaysState {
  const BirthdaysLoading();
}

final class BirthdaysLoaded extends BirthdaysState {
  const BirthdaysLoaded({
    required this.entries,
    required this.months,
    required this.filter,
  });

  final List<BirthdayEntry> entries;
  final List<MonthCount> months;
  final MonthFilter filter;

  List<BirthdayEntry> get shown => switch (filter) {
    AllMonths() => entries,
    OneMonth(:final month) =>
      entries.where((e) => e.date.month == month).toList(),
  };

  @override
  List<Object?> get props => [entries, months, filter];
}

final class BirthdaysFailed extends BirthdaysState {
  const BirthdaysFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
