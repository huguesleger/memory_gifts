import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_text_field.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/photo_box.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/price_occasion_row.dart';

class GiftDetailsFields extends StatelessWidget {
  const GiftDetailsFields({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftFormCubit>();
    const gap = SizedBox(height: AppSpacing.l + 4);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        gap,
        FormSection(
          label: t.giftForm.title,
          tag: Some(t.giftForm.required),
          error: Option.of(
            t.giftForm.titleError,
          ).filter((_) => form.hasTitleError),
          child: FormTextField(
            initialValue: form.title,
            hint: t.giftForm.titleHint,
            hasError: form.hasTitleError,
            onChanged: cubit.changeTitle,
          ),
        ),
        gap,
        FormSection(
          label: t.giftForm.photo,
          tag: Some(t.giftForm.optional),
          child: PhotoBox(
            photo: form.photo,
            existingUrl: form.existingImageUrl,
          ),
        ),
        gap,
        FormSection(
          label: t.giftForm.link,
          tag: Some(t.giftForm.optional),
          child: FormTextField(
            initialValue: form.url,
            hint: t.giftForm.linkHint,
            icon: const Some(LucideIcons.link),
            keyboardType: TextInputType.url,
            textCapitalization: TextCapitalization.none,
            onChanged: cubit.changeUrl,
          ),
        ),
        gap,
        PriceOccasionRow(form: form),
        gap,
        FormSection(
          label: t.giftForm.note,
          tag: Some(t.giftForm.optional),
          child: FormTextField(
            initialValue: form.note,
            hint: t.giftForm.noteHint,
            maxLines: 3,
            keyboardType: TextInputType.multiline,
            onChanged: cubit.changeNote,
          ),
        ),
      ],
    );
  }
}
