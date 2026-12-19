import 'package:equatable/equatable.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/birthday_entry.dart';
import 'package:memory_gifts/features/birthdays/presentation/model/group_filter.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';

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
    required this.groups,
    required this.filter,
    required this.peopleCount,
    required this.sections,
  });

  final List<FamilyGroup> groups;
  final GroupFilter filter;
  final int peopleCount;
  final List<MonthSection> sections;

  @override
  List<Object?> get props => [groups, filter, peopleCount, sections];
}

final class BirthdaysFailed extends BirthdaysState {
  const BirthdaysFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
