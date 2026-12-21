import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/people/domain/entities/circle.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';

sealed class ChildFormStatus extends Equatable {
  const ChildFormStatus();

  @override
  List<Object?> get props => [];
}

final class ChildFormEditing extends ChildFormStatus {
  const ChildFormEditing();
}

final class ChildFormSaving extends ChildFormStatus {
  const ChildFormSaving();
}

final class ChildFormSaved extends ChildFormStatus {
  const ChildFormSaved(this.name);

  final String name;

  @override
  List<Object?> get props => [name];
}

final class ChildFormDeleting extends ChildFormStatus {
  const ChildFormDeleting();
}

final class ChildFormDeleted extends ChildFormStatus {
  const ChildFormDeleted(this.name);

  final String name;

  @override
  List<Object?> get props => [name];
}

final class ChildFormFailed extends ChildFormStatus {
  const ChildFormFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

class ChildFormState extends Equatable {
  const ChildFormState({
    this.editingId = const None(),
    this.circle = const None(),
    this.name = '',
    this.birthday = const None(),
    this.photo = const None(),
    this.existingPhotoUrl = const None(),
    this.otherParentId = const None(),
    this.groupIds = const [],
    this.usefulInfo = const UsefulInfo(),
    this.status = const ChildFormEditing(),
  });

  final Option<String> editingId;
  final Option<Circle> circle;
  final String name;
  final Option<DateTime> birthday;
  final Option<Uint8List> photo;
  final Option<String> existingPhotoUrl;
  final Option<String> otherParentId;
  final List<String> groupIds;
  final UsefulInfo usefulInfo;
  final ChildFormStatus status;

  bool get isEditing => editingId.isSome();

  bool get isSaving => switch (status) {
    ChildFormSaving() || ChildFormSaved() => true,
    ChildFormEditing() ||
    ChildFormDeleting() ||
    ChildFormDeleted() ||
    ChildFormFailed() => false,
  };

  bool get isDeleting => switch (status) {
    ChildFormDeleting() || ChildFormDeleted() => true,
    ChildFormEditing() ||
    ChildFormSaving() ||
    ChildFormSaved() ||
    ChildFormFailed() => false,
  };

  bool get isBusy => isSaving || isDeleting;

  bool get canSubmit => name.trim().isNotEmpty && birthday.isSome() && !isBusy;

  ChildFormState copyWith({
    Option<Circle>? circle,
    String? name,
    Option<DateTime>? birthday,
    Option<Uint8List>? photo,
    Option<String>? existingPhotoUrl,
    Option<String>? otherParentId,
    List<String>? groupIds,
    UsefulInfo? usefulInfo,
    ChildFormStatus status = const ChildFormEditing(),
  }) => ChildFormState(
    editingId: editingId,
    circle: circle ?? this.circle,
    name: name ?? this.name,
    birthday: birthday ?? this.birthday,
    photo: photo ?? this.photo,
    existingPhotoUrl: existingPhotoUrl ?? this.existingPhotoUrl,
    otherParentId: otherParentId ?? this.otherParentId,
    groupIds: groupIds ?? this.groupIds,
    usefulInfo: usefulInfo ?? this.usefulInfo,
    status: status,
  );

  @override
  List<Object?> get props => [
    editingId,
    circle,
    name,
    birthday,
    photo,
    existingPhotoUrl,
    otherParentId,
    groupIds,
    usefulInfo,
    status,
  ];
}
