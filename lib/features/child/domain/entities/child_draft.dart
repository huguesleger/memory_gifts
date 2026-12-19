import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/profile/domain/entities/birthday.dart';

class ChildDraft {
  const ChildDraft({
    required this.displayName,
    required this.birthday,
    required this.photo,
    required this.keptPhotoUrl,
    required this.parentIds,
    required this.groupIds,
  });

  final String displayName;
  final Birthday birthday;
  final Option<Uint8List> photo;
  final Option<String> keptPhotoUrl;
  final List<String> parentIds;
  final List<String> groupIds;
}
