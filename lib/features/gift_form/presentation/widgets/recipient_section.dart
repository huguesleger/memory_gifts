import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_state.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/gift_form_choices.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/field_message.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/recipient_picker.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/secret_banner.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/section_label.dart';

class RecipientSection extends StatelessWidget {
  const RecipientSection({super.key, required this.form});

  final GiftFormReady form;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Padding(
        padding: AppSpacing.paddingHorizontal,
        child: SectionLabel(
          label: t.giftForm.forWho,
          tag: Some(t.giftForm.required),
        ),
      ),
      const SizedBox(height: AppSpacing.s),
      RecipientPicker(form: form),
      ...[
        Option.of(t.giftForm.recipientError)
            .filter((_) => form.hasRecipientError)
            .map((text) => FieldMessage(text: text, isError: true)),
        form.recipient.map(
          (person) => SecretBanner(
            name: person.displayName.trim().split(' ').first,
            isWish: form.isWish,
          ),
        ),
      ].expand(
        (item) => item.match(
          () => const <Widget>[],
          (widget) => [
            Padding(
              padding: AppSpacing.paddingHorizontal.copyWith(top: AppSpacing.s),
              child: widget,
            ),
          ],
        ),
      ),
    ],
  );
}
