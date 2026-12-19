import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/features/gift_detail/presentation/gift_detail_page_route.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_state.dart';

Future<void> openGiftDetail(BuildContext context, String giftId) =>
    switch (context.read<SessionCubit>().state) {
      SessionReady(:final user) => pushPage(
        context,
        GiftDetailPageRoute(giftId: giftId, user: user),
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
