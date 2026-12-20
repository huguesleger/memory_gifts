import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/app_update/data/release_mapper.dart';
import 'package:memory_gifts/features/app_update/domain/entities/app_release.dart';
import 'package:memory_gifts/features/app_update/domain/repository/app_update_repository.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class FirebaseAppUpdateRepository implements AppUpdateRepository {
  FirebaseAppUpdateRepository()
    : _firestore = FirebaseFirestore.instance,
      _preferences = SharedPreferencesAsync();

  static const String _skippedKey = 'update_skipped_build';

  final FirebaseFirestore _firestore;
  final SharedPreferencesAsync _preferences;

  static Failure _failure(Object error, StackTrace _) =>
      UnexpectedFailure(error.toString());

  @override
  TaskEither<Failure, Option<AppRelease>> latestRelease() =>
      TaskEither.tryCatch(() async {
        final snapshot = await _firestore.doc('config/app').get();
        return Option.fromNullable(snapshot.data()).flatMap(releaseFrom);
      }, _failure);

  @override
  TaskEither<Failure, int> installedBuild() => TaskEither.tryCatch(
    () async => Option.fromNullable(
      int.tryParse((await PackageInfo.fromPlatform()).buildNumber),
    ).getOrElse(() => 0),
    _failure,
  );

  @override
  TaskEither<Failure, Option<int>> skippedBuild() => TaskEither.tryCatch(
    () async => Option.fromNullable(await _preferences.getInt(_skippedKey)),
    _failure,
  );

  @override
  TaskEither<Failure, Unit> skip(int build) => TaskEither.tryCatch(() async {
    await _preferences.setInt(_skippedKey, build);
    return unit;
  }, _failure);

  @override
  TaskEither<Failure, Unit> openDownload(String url) =>
      TaskEither.tryCatch(
        () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
        _failure,
      ).flatMap(
        (opened) => opened
            ? TaskEither.of(unit)
            : TaskEither.left(const UnexpectedFailure('launch')),
      );
}
