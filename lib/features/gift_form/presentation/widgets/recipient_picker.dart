import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/recipient_chip.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/self_avatar.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class RecipientPicker extends StatelessWidget {
  const RecipientPicker({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftFormCubit>();
    final others = form.others;
    return SizedBox(
      height: 118,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: AppSpacing.paddingHorizontal.copyWith(left: 12),
        itemCount: others.length + 1,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
        itemBuilder: (context, index) => index == 0
            ? RecipientChip(
                avatar: const SelfAvatar(size: RecipientChip.avatarSize),
                label: t.giftForm.forMe,
                isSelected: form.isWish,
                onTap: () => cubit.selectRecipient(form.uid),
              )
            : _chip(cubit, others[index - 1], index - 1),
      ),
    );
  }

  Widget _chip(GiftFormCubit cubit, Person person, int index) {
    final (background, foreground) =
        PersonAvatar.palette[index % PersonAvatar.palette.length];
    return RecipientChip(
      avatar: PersonAvatar(
        initial: person.initial,
        photoUrl: person.photoUrl,
        size: RecipientChip.avatarSize,
        background: background,
        foreground: foreground,
      ),
      label: person.displayName.trim().split(' ').first,
      caption: switch (person.kind) {
        ChildPerson() => Some(t.giftForm.child),
        AdultPerson() => const None(),
      },
      isSelected: form.recipientId == Some(person.id),
      onTap: () => cubit.selectRecipient(person.id),
    );
  }
}
