import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';

sealed class ProfileSetupStatus {
  const ProfileSetupStatus();
}

class ProfileSetupEditing extends ProfileSetupStatus {
  const ProfileSetupEditing();
}

class ProfileSetupSubmitting extends ProfileSetupStatus {
  const ProfileSetupSubmitting();
}

class ProfileSetupFailed extends ProfileSetupStatus {
  const ProfileSetupFailed(this.failure);

  final Failure failure;
}

class ProfileSetupState {
  const ProfileSetupState({
    required this.displayName,
    this.photo = const None(),
    this.birthday = const None(),
    this.status = const ProfileSetupEditing(),
  });

  final String displayName;
  final Option<Uint8List> photo;
  final Option<DateTime> birthday;
  final ProfileSetupStatus status;

  bool get isSubmitting => status is ProfileSetupSubmitting;

  ProfileSetupState copyWith({
    Option<Uint8List>? photo,
    Option<DateTime>? birthday,
    ProfileSetupStatus? status,
  }) => ProfileSetupState(
    displayName: displayName,
    photo: photo ?? this.photo,
    birthday: birthday ?? this.birthday,
    status: status ?? const ProfileSetupEditing(),
  );
}
