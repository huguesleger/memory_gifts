import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_text_field.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/photo_box.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/price_occasion_row.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/visibility_card.dart';

class GiftFields extends StatelessWidget {
  const GiftFields({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftFormCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.l,
      children: [
        FormSection(
          label: t.giftForm.title,
          isRequired: true,
          error: Option.of(
            t.giftForm.titleError,
          ).filter((_) => form.hasTitleError),
          child: FormTextField(
            key: ValueKey(form.preview.titleFilled),
            initialValue: form.title,
            hint: t.giftForm.titleHint,
            hasError: form.hasTitleError,
            onChanged: cubit.changeTitle,
          ),
        ),
        FormSection(
          label: t.giftForm.photo,
          child: PhotoBox(form: form),
        ),
        PriceOccasionRow(key: ValueKey(form.preview.priceFilled), form: form),
        FormSection(
          label: t.giftForm.note,
          child: FormTextField(
            initialValue: form.note,
            hint: t.giftForm.noteHint,
            maxLines: 3,
            keyboardType: TextInputType.multiline,
            onChanged: cubit.changeNote,
          ),
        ),
        VisibilityCard(form: form),
      ],
    );
  }
}
