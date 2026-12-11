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
    this.day = const None(),
    this.month = const None(),
    this.year = const None(),
    this.status = const ProfileSetupEditing(),
  });

  final String displayName;
  final Option<Uint8List> photo;
  final Option<int> day;
  final Option<int> month;
  final Option<int> year;
  final ProfileSetupStatus status;

  ProfileSetupState copyWith({
    String? displayName,
    Option<Uint8List>? photo,
    Option<int>? day,
    Option<int>? month,
    Option<int>? year,
    ProfileSetupStatus? status,
  }) =>
      ProfileSetupState(
        displayName: displayName ?? this.displayName,
        photo: photo ?? this.photo,
        day: day ?? this.day,
        month: month ?? this.month,
        year: year ?? this.year,
        status: status ?? const ProfileSetupEditing(),
      );
}
