import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_text_field.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/occasion_chip.dart';

class PriceOccasionRow extends StatelessWidget {
  const PriceOccasionRow({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftFormCubit>();
    OccasionChip chip(GiftOccasion occasion, String label) => OccasionChip(
      label: label,
      isSelected: form.isOccasion(occasion),
      onTap: () => cubit.toggleOccasion(occasion),
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: FormSection(
            label: t.giftForm.price,
            error: Option.of(
              t.giftForm.priceError,
            ).filter((_) => form.hasPriceError),
            child: SizedBox(
              height: PriceOccasionMetrics.height,
              child: FormTextField(
                initialValue: form.price,
                hint: '0',
                hasError: form.hasPriceError,
                suffix: const Some('€'),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: cubit.changePrice,
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.m),
        IntrinsicWidth(
          child: FormSection(
            label: t.giftForm.occasion,
            child: Row(
              children: [
                chip(const BirthdayOccasion(), t.giftForm.birthday),
                const SizedBox(width: AppSpacing.s),
                chip(const ChristmasOccasion(), t.giftForm.christmas),
                const SizedBox(width: AppSpacing.s),
                chip(const OtherOccasion(), t.giftForm.other),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
