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
import 'package:memory_gifts/features/gift_form/presentation/widgets/occasion_chip.dart';

class OccasionSection extends StatelessWidget {
  const OccasionSection({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftFormCubit>();
    OccasionChip chip(GiftOccasion occasion, String label) => OccasionChip(
      label: label,
      isSelected: form.isOccasion(occasion),
      onTap: () => cubit.toggleOccasion(occasion),
    );
    return FormSection(
      label: t.giftForm.occasion,
      tag: Some(t.giftForm.optional),
      child: Row(
        spacing: AppSpacing.s,
        children: [
          chip(const BirthdayOccasion(), t.giftForm.birthday),
          chip(const ChristmasOccasion(), t.giftForm.christmas),
          chip(const OtherOccasion(), t.giftForm.other),
        ],
      ),
    );
  }
}
