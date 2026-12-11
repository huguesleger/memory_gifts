import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

class ProfileDraft {
  const ProfileDraft({
    required this.uid,
    required this.displayName,
    required this.photo,
    required this.birthday,
  });

  final String uid;
  final String displayName;
  final Option<Uint8List> photo;
  final Option<Birthday> birthday;
}
