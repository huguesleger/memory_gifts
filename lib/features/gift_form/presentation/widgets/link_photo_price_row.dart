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
import 'package:memory_gifts/features/gift_form/presentation/widgets/link_photo_square.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/skeleton_field.dart';

class LinkPhotoPriceRow extends StatelessWidget {
  const LinkPhotoPriceRow({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) {
    final filled = form.preview.priceFilled;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinkPhotoSquare(form: form),
        const SizedBox(width: AppSpacing.l),
        Expanded(
          child: FormSection(
            label: t.giftForm.priceShort,
            tag: form.preview.isLoading
                ? const None()
                : Some(filled ? t.giftForm.auto : t.giftForm.optional),
            isTagAccent: filled,
            error: Option.of(
              t.giftForm.priceError,
            ).filter((_) => form.hasPriceError),
            child: form.preview.isLoading
                ? const SkeletonField(barWidthFactor: 0.55)
                : FormTextField(
                    key: ValueKey('price-${form.preview.runtimeType}'),
                    initialValue: form.price,
                    hint: '0,00',
                    hasError: form.hasPriceError,
                    suffix: const Some('€'),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    onChanged: context.read<GiftFormCubit>().changePrice,
                  ),
          ),
        ),
      ],
    );
  }
}
