import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/form/app_text_field.dart';
import 'package:memory_gifts/core/widgets/form/validators.dart';

class FirstNameField extends StatelessWidget {
  const FirstNameField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) => AppTextField(
    controller: controller,
    hint: t.auth.firstNameHint,
    icon: const Some(LucideIcons.user),
    validate: validateRequired,
    textCapitalization: TextCapitalization.words,
    autofillHints: const [AutofillHints.givenName],
  );
}
