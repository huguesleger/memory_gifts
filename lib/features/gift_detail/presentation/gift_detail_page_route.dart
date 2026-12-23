import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/gift_detail_bones.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/error/error_page.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/core/widgets/feedback/show_success.dart';
import 'package:memory_gifts/features/gift_detail/presentation/cubit/gift_detail_cubit.dart';
import 'package:memory_gifts/features/gift_detail/presentation/cubit/gift_detail_state.dart';
import 'package:memory_gifts/features/gift_detail/presentation/gift_detail_screen.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/detail_message.dart';
import 'package:memory_gifts/features/gift_given/presentation/open_gift_given.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class GiftDetailPageRoute extends StatelessWidget {
  const GiftDetailPageRoute({
    super.key,
    required this.giftId,
    required this.user,
  });

  final String giftId;
  final AppUser user;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => GiftDetailCubit(
      giftId: giftId,
      uid: user.uid,
      groupIds: user.groupIds,
      peopleRepository: context.read(),
      giftRepository: context.read(),
    )..start(),
    child: BlocConsumer<GiftDetailCubit, GiftDetailState>(
      listenWhen: (previous, current) => switch ((previous, current)) {
        (final GiftDetailLoaded before, final GiftDetailLoaded after) =>
          before.actionFailure != after.actionFailure ||
              before.celebration != after.celebration,
        (GiftDetailLoaded(), GiftDetailGone(deletedByMe: true)) => true,
        _ => false,
      },
      listener: (context, state) => switch (state) {
        GiftDetailLoaded(:final actionFailure, :final celebration) =>
          celebration.match(
            () => actionFailure.map((failure) => showFailure(context, failure)),
            (given) => Some(openGiftGiven(context, given)),
          ),
        GiftDetailGone() => _closeAfterDelete(context),
        GiftDetailLoading() || GiftDetailFailed() => null,
      },
      builder: (context, state) => switch (state) {
        GiftDetailLoading() => GiftDetailScreen(
          state: GiftDetailLoaded(view: giftDetailBones),
          isLoading: true,
        ),
        final GiftDetailLoaded loaded => GiftDetailScreen(state: loaded),
        GiftDetailGone() => DetailMessage(message: t.giftDetail.gone),
        GiftDetailFailed(:final failure) => ErrorPage(
          failure: failure,
          onRetry: context.read<GiftDetailCubit>().retry,
        ),
      },
    ),
  );

  void _closeAfterDelete(BuildContext context) {
    showSuccess(context, t.giftDetail.deleted);
    Navigator.of(context).pop();
  }
}
