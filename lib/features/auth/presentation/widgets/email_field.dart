import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/widgets/form/app_text_field.dart';
import 'package:memory_gifts/core/widgets/form/validators.dart';

class EmailField extends StatelessWidget {
  const EmailField({
    super.key,
    required this.controller,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted = const None(),
  });

  final TextEditingController controller;
  final TextInputAction textInputAction;
  final Option<VoidCallback> onSubmitted;

  @override
  Widget build(BuildContext context) => AppTextField(
    controller: controller,
    hint: t.auth.emailHint,
    icon: const Some(LucideIcons.mail),
    validate: validateEmail,
    keyboardType: TextInputType.emailAddress,
    textInputAction: textInputAction,
    autofillHints: const [AutofillHints.email],
    onSubmitted: onSubmitted,
  );
}
