import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/app_update/domain/entities/app_release.dart';

abstract interface class AppUpdateRepository {
  TaskEither<Failure, Option<AppRelease>> latestRelease();

  TaskEither<Failure, int> installedBuild();

  TaskEither<Failure, Option<int>> skippedBuild();

  TaskEither<Failure, Unit> skip(int build);

  TaskEither<Failure, Unit> openDownload(String url);
}
