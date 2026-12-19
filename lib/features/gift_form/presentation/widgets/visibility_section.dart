import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/visibility_mode.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_list_card.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/check_row.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/visibility_hint.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/visibility_switch.dart';

class VisibilitySection extends StatelessWidget {
  const VisibilitySection({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<GiftFormCubit>();
    final rows = switch (form.mode) {
      GroupsMode() => [
        for (final group in form.sharedGroups)
          CheckRow(
            title: group.name,
            subtitle: group.memberIds.length > 1
                ? t.giftForm.membersMany(n: group.memberIds.length)
                : t.giftForm.membersOne(n: group.memberIds.length),
            isChecked: form.groupIds.contains(group.id),
            onTap: () => cubit.toggleGroup(group.id),
          ),
      ],
      PrivateMode() => [
        for (final (index, person) in form.invitees.indexed)
          CheckRow(
            title: person.displayName,
            subtitle: person.groupNames.join(' · '),
            isChecked: form.invitedIds.contains(person.id),
            onTap: () => cubit.toggleInvite(person.id),
            leading: Some(_avatar(person.initial, person.photoUrl, index)),
          ),
      ],
    };
    return FormSection(
      label: form.isWish ? t.giftForm.whoSeesWish : t.giftForm.whoSeesIdea,
      error: Option.of(
        t.giftForm.groupsError,
      ).filter((_) => form.hasGroupsError),
      hint: Some(visibilityHint(form)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          VisibilitySwitch(mode: form.mode),
          const SizedBox(height: AppSpacing.m - 4),
          if (rows.isNotEmpty) CheckListCard(rows: rows),
        ],
      ),
    );
  }

  Widget _avatar(String initial, Option<String> photoUrl, int index) {
    final (background, foreground) =
        PersonAvatar.palette[(index + 1) % PersonAvatar.palette.length];
    return PersonAvatar(
      initial: initial,
      photoUrl: photoUrl,
      size: 44,
      background: background,
      foreground: foreground,
    );
  }
}
