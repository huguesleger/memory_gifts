import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/link_preview_status.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_text_field.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/preview_warning.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/skeleton_field.dart';

class LinkTitleSection extends StatelessWidget {
  const LinkTitleSection({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) {
    final filled = form.preview.titleFilled;
    return FormSection(
      label: t.giftForm.title,
      tag: Some(filled ? t.giftForm.filledFromLink : t.giftForm.required),
      isTagAccent: filled,
      error: Option.of(t.giftForm.titleError).filter((_) => form.hasTitleError),
      child: switch (form.preview) {
        PreviewLoading() => const SkeletonField(),
        NoPreview() || PreviewDone() || PreviewFailed() => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FormTextField(
              key: ValueKey('title-${form.preview.runtimeType}'),
              initialValue: form.title,
              hint: t.giftForm.linkTitleHint,
              hasError: form.hasTitleError,
              autofocus: form.preview is PreviewFailed,
              onChanged: context.read<GiftFormCubit>().changeTitle,
            ),
            if (form.preview is PreviewFailed && form.title.trim().isEmpty)
              const PreviewWarning(),
          ],
        ),
      },
    );
  }
}
