import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/app_update/domain/entities/app_release.dart';

NoteIcon _icon(Object? value) => switch (value) {
  'link' => const LinkNoteIcon(),
  'bell' => const BellNoteIcon(),
  'bug' => const BugNoteIcon(),
  'gift' => const GiftNoteIcon(),
  _ => const SparkleNoteIcon(),
};

Option<ReleaseNote> _note(Object? value) => switch (value) {
  {'title': final String title} && final Map<Object?, Object?> map => Some(
    ReleaseNote(
      icon: _icon(map['icon']),
      title: title,
      subtitle: switch (map['subtitle']) {
        final String subtitle => subtitle,
        _ => '',
      },
    ),
  ),
  _ => const None(),
};

Option<AppRelease> releaseFrom(Map<String, dynamic> data) => switch (data) {
  {
    'version': final String version,
    'build': final int build,
    'apkUrl': final String apkUrl,
  } =>
    Some(
      AppRelease(
        version: version,
        build: build,
        minBuild: switch (data['minBuild']) {
          final int minBuild => minBuild,
          _ => 0,
        },
        apkUrl: apkUrl,
        notes: switch (data['notes']) {
          final List<Object?> notes =>
            notes
                .map(_note)
                .whereType<Some<ReleaseNote>>()
                .map((n) => n.value)
                .toList(),
          _ => const [],
        },
      ),
    ),
  _ => const None(),
};
