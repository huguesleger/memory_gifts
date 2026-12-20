import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/util/safe_cubit.dart';
import 'package:memory_gifts/features/app_update/domain/entities/update_status.dart';
import 'package:memory_gifts/features/app_update/domain/repository/app_update_repository.dart';
import 'package:memory_gifts/features/app_update/presentation/cubit/app_update_state.dart';

class AppUpdateCubit extends SafeCubit<AppUpdateState> {
  AppUpdateCubit({required AppUpdateRepository repository})
    : _repository = repository,
      super(const AppUpdateState());

  final AppUpdateRepository _repository;

  Future<Unit> check() => _repository
      .latestRelease()
      .flatMap(
        (release) => _repository.installedBuild().flatMap(
          (installed) => _repository.skippedBuild().map(
            (skipped) => updateStatus(
              release: release,
              installedBuild: installed,
              skippedBuild: skipped,
            ),
          ),
        ),
      )
      .match(
        (_) => const AppUpdateState(),
        (status) => AppUpdateState(status: status),
      )
      .map(emit)
      .map((_) => unit)
      .run();

  Future<Unit> later() => switch (state.status) {
    OptionalUpdate(:final release) =>
      _repository
          .skip(release.build)
          .match((_) => unit, (_) => unit)
          .map((_) => emit(const AppUpdateState()))
          .map((_) => unit)
          .run(),
    RequiredUpdate() || UpToDate() => Future.value(unit),
  };

  Future<Unit> update() => switch (state.status) {
    OptionalUpdate(:final release) || RequiredUpdate(:final release) =>
      _repository
          .openDownload(release.apkUrl)
          .match(
            (_) => AppUpdateState(status: state.status, openFailed: true),
            (_) => AppUpdateState(status: state.status),
          )
          .map(emit)
          .map((_) => unit)
          .run(),
    UpToDate() => Future.value(unit),
  };
}
