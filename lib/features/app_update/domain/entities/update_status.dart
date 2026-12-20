import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/app_update/domain/entities/app_release.dart';

sealed class UpdateStatus {
  const UpdateStatus();
}

final class UpToDate extends UpdateStatus {
  const UpToDate();
}

final class OptionalUpdate extends UpdateStatus {
  const OptionalUpdate(this.release);

  final AppRelease release;
}

final class RequiredUpdate extends UpdateStatus {
  const RequiredUpdate(this.release);

  final AppRelease release;
}

UpdateStatus updateStatus({
  required Option<AppRelease> release,
  required int installedBuild,
  required Option<int> skippedBuild,
}) => release.match(
  () => const UpToDate(),
  (release) => installedBuild < release.minBuild
      ? RequiredUpdate(release)
      : installedBuild < release.build &&
            skippedBuild.match(() => true, (skipped) => skipped < release.build)
      ? OptionalUpdate(release)
      : const UpToDate(),
);
