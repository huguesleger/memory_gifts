import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/app_update/data/release_mapper.dart';
import 'package:memory_gifts/features/app_update/domain/entities/app_release.dart';
import 'package:memory_gifts/features/app_update/domain/entities/update_status.dart';

final _release = releaseFrom({
  'version': '1.2.0',
  'build': 3,
  'minBuild': 2,
  'apkUrl': 'https://exemple.fr/app.apk',
  'notes': [
    {'icon': 'link', 'title': 'Partage de liens', 'subtitle': 'Amazon'},
    {'icon': 'inconnu', 'title': 'Autre'},
    {'subtitle': 'sans titre'},
  ],
});

UpdateStatus _status(int installed, {Option<int> skipped = const None()}) =>
    updateStatus(
      release: _release,
      installedBuild: installed,
      skippedBuild: skipped,
    );

void main() {
  test('lit la version et ignore les nouveautés sans titre', () {
    final release = _release.toNullable()!;
    expect(release.build, 3);
    expect(release.notes.length, 2);
    expect(release.notes.first.icon, isA<LinkNoteIcon>());
    expect(release.notes.last.icon, isA<SparkleNoteIcon>());
  });

  test('document incomplet : pas de mise à jour', () {
    expect(releaseFrom({'version': '1.2.0'}), const None());
  });

  test('requise sous la version minimale, proposée sinon', () {
    expect(_status(1), isA<RequiredUpdate>());
    expect(_status(2), isA<OptionalUpdate>());
    expect(_status(3), isA<UpToDate>());
  });

  test('« Plus tard » masque cette version, pas la suivante', () {
    expect(_status(2, skipped: const Some(3)), isA<UpToDate>());
    expect(_status(2, skipped: const Some(2)), isA<OptionalUpdate>());
    expect(_status(1, skipped: const Some(3)), isA<RequiredUpdate>());
  });
}
