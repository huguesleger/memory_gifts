import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';
import 'package:memory_gifts/core/widgets/loader/app_loader_page.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/core/widgets/feedback/show_success.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/gift_form_screen.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/form_submission.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/core/widgets/error/error_page.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class GiftFormPageRoute extends StatelessWidget {
  const GiftFormPageRoute({
    super.key,
    required this.user,
    this.recipientId = const None(),
    this.editing = const None(),
    this.sharedLink = const None(),
  });

  final AppUser user;
  final Option<String> recipientId;
  final Option<Gift> editing;
  final Option<SharedLink> sharedLink;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => GiftFormCubit(
      uid: user.uid,
      groupIds: user.groupIds,
      recipientId: recipientId,
      editing: editing,
      sharedLink: sharedLink,
      peopleRepository: context.read(),
      linkPreviewRepository: context.read(),
      giftRepository: context.read(),
      imagePicker: context.read(),
    )..start(),
    child: BlocConsumer<GiftFormCubit, GiftFormState>(
      listenWhen: (previous, current) => switch ((previous, current)) {
        (final GiftFormReady before, final GiftFormReady after) =>
          before.submission != after.submission,
        _ => false,
      },
      listener: (context, state) => switch (state) {
        GiftFormReady(:final submission) => switch (submission) {
          Saved() => _close(context, state),
          SaveFailed(:final failure) => showFailure(context, failure),
          Editing() || Saving() => null,
        },
        GiftFormLoading() || GiftFormFailed() => null,
      },
      builder: (context, state) => switch (state) {
        GiftFormLoading() => const AppLoaderPage(),
        final GiftFormReady form => GiftFormScreen(form: form),
        GiftFormFailed(:final failure) => ErrorPage(
          failure: failure,
          onRetry: context.read<GiftFormCubit>().retry,
        ),
      },
    ),
  );

  void _close(BuildContext context, GiftFormReady form) {
    showSuccess(
      context,
      form.isEditing
          ? t.giftForm.savedChanges
          : form.isWish
          ? t.giftForm.savedWish
          : t.giftForm.savedIdea,
    );
    Navigator.of(context).pop();
  }
}
