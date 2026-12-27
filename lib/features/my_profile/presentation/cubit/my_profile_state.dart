import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/profile_tab.dart';
import 'package:memory_gifts/features/profile/domain/entities/profile_update.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';

sealed class ProfileSaveStatus {
  const ProfileSaveStatus();
}

final class ProfileEditing extends ProfileSaveStatus {
  const ProfileEditing();
}

final class ProfileSaving extends ProfileSaveStatus {
  const ProfileSaving();
}

final class ProfileSaved extends ProfileSaveStatus {
  const ProfileSaved();
}

final class InfoSaving extends ProfileSaveStatus {
  const InfoSaving();
}

final class InfoSaved extends ProfileSaveStatus {
  const InfoSaved();
}

final class ProfileSaveFailed extends ProfileSaveStatus {
  const ProfileSaveFailed(this.failure);

  final Failure failure;
}

class MyProfileState extends Equatable {
  const MyProfileState({
    required this.uid,
    required this.displayName,
    required this.birthday,
    required this.currentPhotoUrl,
    required this.usefulInfo,
    this.photo = const KeepPhoto(),
    this.showErrors = false,
    this.status = const ProfileEditing(),
    this.tab = const AccountTab(),
  });

  final String uid;
  final String displayName;
  final Option<DateTime> birthday;
  final Option<String> currentPhotoUrl;
  final UsefulInfo usefulInfo;
  final PhotoChange photo;
  final bool showErrors;
  final ProfileSaveStatus status;
  final ProfileTab tab;

  bool get hasNameError => showErrors && displayName.trim().isEmpty;

  bool get isSaving => status is ProfileSaving || status is ProfileSaved;

  bool get isSavingInfo => status is InfoSaving;

  bool get hasPhoto => switch (photo) {
    KeepPhoto() => currentPhotoUrl.isSome(),
    NewPhoto() => true,
    RemovePhoto() => false,
  };

  MyProfileState copyWith({
    String? displayName,
    Option<DateTime>? birthday,
    PhotoChange? photo,
    UsefulInfo? usefulInfo,
    bool? showErrors,
    ProfileSaveStatus? status,
    ProfileTab? tab,
  }) => MyProfileState(
    uid: uid,
    displayName: displayName ?? this.displayName,
    birthday: birthday ?? this.birthday,
    currentPhotoUrl: currentPhotoUrl,
    usefulInfo: usefulInfo ?? this.usefulInfo,
    photo: photo ?? this.photo,
    showErrors: showErrors ?? this.showErrors,
    status: status ?? this.status,
    tab: tab ?? this.tab,
  );

  @override
  List<Object?> get props => [
    uid,
    displayName,
    birthday,
    currentPhotoUrl,
    usefulInfo,
    photo,
    showErrors,
    status,
    tab,
  ];
}
