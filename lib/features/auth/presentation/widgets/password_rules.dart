import 'package:flutter/material.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/auth/domain/rules/password_rule.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/password_rule_chip.dart';

class PasswordRules extends StatelessWidget {
  const PasswordRules({super.key, required this.password});

  final TextEditingController password;

  String _label(PasswordRule rule) => switch (rule) {
    PasswordMinLength() => t.auth.rules.minLength,
    PasswordDigit() => t.auth.rules.digit,
    PasswordUppercase() => t.auth.rules.uppercase,
    PasswordSpecial() => t.auth.rules.special,
  };

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.only(top: AppSpacing.s + 2),
    child: ValueListenableBuilder<TextEditingValue>(
      valueListenable: password,
      builder: (context, value, _) => Wrap(
        spacing: 6,
        runSpacing: 6,
        children: PasswordRule.all
            .map(
              (rule) => PasswordRuleChip(
                label: _label(rule),
                checked: rule.isMetBy(value.text),
              ),
            )
            .toList(),
      ),
    ),
  );
}
