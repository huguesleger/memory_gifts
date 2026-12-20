import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';

sealed class PhotoChange {
  const PhotoChange();
}

final class KeepPhoto extends PhotoChange {
  const KeepPhoto();
}

final class NewPhoto extends PhotoChange {
  const NewPhoto(this.bytes);

  final Uint8List bytes;
}

final class RemovePhoto extends PhotoChange {
  const RemovePhoto();
}

class ProfileUpdate {
  const ProfileUpdate({
    required this.uid,
    required this.displayName,
    required this.birthday,
    required this.photo,
    required this.usefulInfo,
  });

  final String uid;
  final String displayName;
  final Option<Birthday> birthday;
  final PhotoChange photo;
  final UsefulInfo usefulInfo;
}
