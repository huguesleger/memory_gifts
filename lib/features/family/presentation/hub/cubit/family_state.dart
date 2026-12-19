import 'package:equatable/equatable.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/family/presentation/hub/model/family_overview.dart';

sealed class FamilyState extends Equatable {
  const FamilyState();

  @override
  List<Object?> get props => [];
}

final class FamilyLoading extends FamilyState {
  const FamilyLoading();
}

final class FamilyLoaded extends FamilyState {
  const FamilyLoaded(this.overview);

  final FamilyOverview overview;

  @override
  List<Object?> get props => [overview];
}

final class FamilyFailed extends FamilyState {
  const FamilyFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
