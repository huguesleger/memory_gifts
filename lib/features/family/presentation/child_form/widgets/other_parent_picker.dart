import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/avatar/person_avatar.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/recipient_chip.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';

class OtherParentPicker extends StatelessWidget {
  const OtherParentPicker({
    super.key,
    required this.adults,
    required this.selected,
  });

  final List<Person> adults;
  final Option<String> selected;

  @override
  Widget build(BuildContext context) => FormSection(
    label: t.family.child.otherParent,
    tag: Some(t.family.child.optional),
    hint: adults.isEmpty ? const None() : Some(t.family.child.otherParentHint),
    child: adults.isEmpty
        ? Text(
            t.family.child.noAdults,
            style: AppTypo.body.copyWith(fontSize: 15),
          )
        : SizedBox(
            height: 104,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: adults.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.s),
              itemBuilder: (context, index) {
                final adult = adults[index];
                final (background, foreground) =
                    PersonAvatar.palette[index % PersonAvatar.palette.length];
                return RecipientChip(
                  avatar: PersonAvatar(
                    initial: adult.initial,
                    photoUrl: adult.photoUrl,
                    size: 56,
                    background: background,
                    foreground: foreground,
                  ),
                  label: adult.displayName,
                  isSelected: selected == Some(adult.id),
                  onTap: () =>
                      context.read<ChildFormCubit>().toggleParent(adult.id),
                );
              },
            ),
          ),
  );
}
