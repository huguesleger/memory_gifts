import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/open_gift_form.dart';
import 'package:memory_gifts/features/people/domain/entities/person.dart';
import 'package:memory_gifts/features/person/presentation/model/person_texts.dart';

class AddGiftBar extends StatelessWidget {
  const AddGiftBar({super.key, required this.person, required this.isMe});

  final Person person;
  final bool isMe;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    minimum: const EdgeInsets.fromLTRB(
      AppSpacing.page,
      0,
      AppSpacing.page,
      AppSpacing.m,
    ),
    child: SizedBox(
      height: 64,
      child: AppButton.primary(
        label: isMe
            ? t.person.addWish
            : t.person.addFor(name: firstName(person.displayName)),
        icon: const Some(Icon(LucideIcons.plus, size: 28)),
        onPressed: Some(
          () => openGiftForm(context, recipientId: Some(person.id)),
        ),
      ),
    ),
  );
}
