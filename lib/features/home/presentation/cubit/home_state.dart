import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/home/presentation/model/home_overview.dart';

sealed class HomeState {
  const HomeState();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeLoaded extends HomeState {
  const HomeLoaded(this.overview);

  final HomeOverview overview;
}

final class HomeFailed extends HomeState {
  const HomeFailed(this.failure);

  final Failure failure;
}
