import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/form_submission.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/visibility_mode.dart';
import 'package:memory_gifts/features/people/domain/entities/circle.dart';

sealed class GiftFormState extends Equatable {
  const GiftFormState();

  @override
  List<Object?> get props => const [];
}

final class GiftFormLoading extends GiftFormState {
  const GiftFormLoading();
}

final class GiftFormFailed extends GiftFormState {
  const GiftFormFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

final class GiftFormReady extends GiftFormState {
  const GiftFormReady({
    required this.circle,
    required this.uid,
    required this.recipientId,
    required this.groupIds,
    this.editingId = const None(),
    this.existingImageUrl = const None(),
    this.title = '',
    this.url = '',
    this.price = '',
    this.note = '',
    this.occasion = const None(),
    this.mode = const GroupsMode(),
    this.invitedIds = const {},
    this.photo = const None(),
    this.showErrors = false,
    this.submission = const Editing(),
  });

  final Circle circle;
  final String uid;
  final Option<String> recipientId;
  final Set<String> groupIds;
  final Option<String> editingId;
  final Option<String> existingImageUrl;
  final String title;
  final String url;
  final String price;
  final String note;
  final Option<GiftOccasion> occasion;
  final VisibilityMode mode;
  final Set<String> invitedIds;
  final Option<Uint8List> photo;
  final bool showErrors;
  final FormSubmission submission;

  GiftFormReady copyWith({
    Option<String>? recipientId,
    Set<String>? groupIds,
    Option<String>? existingImageUrl,
    String? title,
    String? url,
    String? price,
    String? note,
    Option<GiftOccasion>? occasion,
    VisibilityMode? mode,
    Set<String>? invitedIds,
    Option<Uint8List>? photo,
    bool? showErrors,
    FormSubmission? submission,
  }) => GiftFormReady(
    circle: circle,
    uid: uid,
    recipientId: recipientId ?? this.recipientId,
    groupIds: groupIds ?? this.groupIds,
    editingId: editingId,
    existingImageUrl: existingImageUrl ?? this.existingImageUrl,
    title: title ?? this.title,
    url: url ?? this.url,
    price: price ?? this.price,
    note: note ?? this.note,
    occasion: occasion ?? this.occasion,
    mode: mode ?? this.mode,
    invitedIds: invitedIds ?? this.invitedIds,
    photo: photo ?? this.photo,
    showErrors: showErrors ?? this.showErrors,
    submission: submission ?? this.submission,
  );

  @override
  List<Object?> get props => [
    circle,
    uid,
    recipientId,
    groupIds,
    editingId,
    existingImageUrl,
    title,
    url,
    price,
    note,
    occasion.map((o) => o.runtimeType),
    mode.runtimeType,
    invitedIds,
    photo,
    showErrors,
    submission,
  ];
}
