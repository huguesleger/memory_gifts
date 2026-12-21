import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift_form/presentation/gift_form_page_route.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_state.dart';

Future<void> openGiftForm(
  BuildContext context, {
  Option<String> recipientId = const None(),
  Option<Gift> editing = const None(),
  Option<SharedLink> sharedLink = const None(),
}) => switch (context.read<SessionCubit>().state) {
  SessionReady(:final user) => pushPage(
    context,
    GiftFormPageRoute(
      user: user,
      recipientId: recipientId,
      editing: editing,
      sharedLink: sharedLink,
    ),
  ),
  SessionLoading() ||
  SessionNeedsOnboarding() ||
  SessionSignedOut() ||
  SessionNeedsProfile() ||
  SessionNeedsGroup() ||
  SessionGroupJoined() ||
  SessionNeedsNotifications() ||
  SessionFailed() => Future.value(),
};
