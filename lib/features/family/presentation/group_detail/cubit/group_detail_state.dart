import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

sealed class GroupFeedback extends Equatable {
  const GroupFeedback();

  @override
  List<Object?> get props => [];
}

final class GroupRenamed extends GroupFeedback {
  const GroupRenamed();
}

final class CodeRegenerated extends GroupFeedback {
  const CodeRegenerated();
}

final class MemberPromoted extends GroupFeedback {
  const MemberPromoted(this.name);

  final String name;

  @override
  List<Object?> get props => [name];
}

final class MemberRemoved extends GroupFeedback {
  const MemberRemoved(this.name);

  final String name;

  @override
  List<Object?> get props => [name];
}

final class GroupActionFailed extends GroupFeedback {
  const GroupActionFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

sealed class GroupDetailState extends Equatable {
  const GroupDetailState();

  @override
  List<Object?> get props => [];
}

final class GroupDetailLoading extends GroupDetailState {
  const GroupDetailLoading();
}

final class GroupDetailLoaded extends GroupDetailState {
  const GroupDetailLoaded({
    required this.group,
    required this.people,
    this.isBusy = false,
    this.isLeaving = false,
    this.feedback = const None(),
  });

  final FamilyGroup group;
  final List<Person> people;
  final bool isBusy;
  final bool isLeaving;
  final Option<GroupFeedback> feedback;

  GroupDetailLoaded copyWith({
    FamilyGroup? group,
    List<Person>? people,
    bool? isBusy,
    bool? isLeaving,
    Option<GroupFeedback> feedback = const None(),
  }) => GroupDetailLoaded(
    group: group ?? this.group,
    people: people ?? this.people,
    isBusy: isBusy ?? this.isBusy,
    isLeaving: isLeaving ?? this.isLeaving,
    feedback: feedback,
  );

  @override
  List<Object?> get props => [group, people, isBusy, isLeaving, feedback];
}

final class GroupDetailGone extends GroupDetailState {
  const GroupDetailGone({required this.hasLeft});

  final bool hasLeft;

  @override
  List<Object?> get props => [hasLeft];
}

final class GroupDetailFailed extends GroupDetailState {
  const GroupDetailFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
