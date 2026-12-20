import 'package:equatable/equatable.dart';

sealed class NoteIcon {
  const NoteIcon();
}

final class LinkNoteIcon extends NoteIcon {
  const LinkNoteIcon();
}

final class BellNoteIcon extends NoteIcon {
  const BellNoteIcon();
}

final class BugNoteIcon extends NoteIcon {
  const BugNoteIcon();
}

final class GiftNoteIcon extends NoteIcon {
  const GiftNoteIcon();
}

final class SparkleNoteIcon extends NoteIcon {
  const SparkleNoteIcon();
}

class ReleaseNote extends Equatable {
  const ReleaseNote({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final NoteIcon icon;
  final String title;
  final String subtitle;

  @override
  List<Object?> get props => [icon.runtimeType, title, subtitle];
}

class AppRelease extends Equatable {
  const AppRelease({
    required this.version,
    required this.build,
    required this.minBuild,
    required this.apkUrl,
    required this.notes,
  });

  final String version;
  final int build;
  final int minBuild;
  final String apkUrl;
  final List<ReleaseNote> notes;

  @override
  List<Object?> get props => [version, build, minBuild, apkUrl, notes];
}
