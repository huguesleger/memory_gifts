import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/field_message.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_text_field.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/link_photo_price_row.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/link_title_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/link_url_field.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/occasion_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/reading_page_line.dart';

class LinkDetailsFields extends StatelessWidget {
  const LinkDetailsFields({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftFormCubit>();
    const gap = SizedBox(height: AppSpacing.l + 4);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        gap,
        LinkTitleSection(form: form),
        const SizedBox(height: AppSpacing.l),
        LinkPhotoPriceRow(form: form),
        gap,
        FormSection(
          label: t.giftForm.link,
          child: LinkUrlField(
            initialValue: form.url,
            onChanged: cubit.changeUrl,
          ),
        ),
        if (form.preview.isLoading) const ReadingPageLine(),
        const SizedBox(height: AppSpacing.m),
        FieldMessage(text: t.giftForm.moreBelow),
        gap,
        OccasionSection(form: form),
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
