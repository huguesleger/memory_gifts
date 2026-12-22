import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/person/presentation/model/person_overview.dart';

sealed class PersonState {
  const PersonState();
}

final class PersonLoading extends PersonState {
  const PersonLoading();
}

final class PersonLoaded extends PersonState {
  const PersonLoaded({
    required this.overview,
    this.pendingIds = const {},
    this.actionFailure = const None(),
  });

  final PersonOverview overview;
  final Set<String> pendingIds;
  final Option<Failure> actionFailure;

  PersonLoaded copyWith({
    PersonOverview? overview,
    Set<String>? pendingIds,
    Option<Failure>? actionFailure,
  }) => PersonLoaded(
    overview: overview ?? this.overview,
    pendingIds: pendingIds ?? this.pendingIds,
    actionFailure: actionFailure ?? this.actionFailure,
  );
}

final class PersonFailed extends PersonState {
  const PersonFailed(this.failure);

  final Failure failure;
}
