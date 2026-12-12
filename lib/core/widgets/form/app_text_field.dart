import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.validate,
    this.hint = const None(),
    this.icon = const None(),
    this.trailing = const None(),
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.textInputAction = TextInputAction.next,
    this.autofillHints = const [],
    this.onSubmitted = const None(),
  });

  final TextEditingController controller;
  final String label;
  final Option<String> Function(String value) validate;
  final Option<String> hint;
  final Option<IconData> icon;
  final Option<Widget> trailing;
  final TextInputType keyboardType;
  final bool obscureText;
  final TextInputAction textInputAction;
  final List<String> autofillHints;
  final Option<VoidCallback> onSubmitted;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: AppTypo.fieldLabel),
      const SizedBox(height: AppSpacing.s),
      TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        textInputAction: textInputAction,
        autofillHints: autofillHints,
        onFieldSubmitted: (_) => onSubmitted.map((submit) => submit()),
        decoration: InputDecoration(
          hintText: hint.toNullable(),
          prefixIcon: icon.map(Icon.new).toNullable(),
          suffixIcon: trailing.toNullable(),
        ),
        validator: (value) => validate((value ?? '').trim()).toNullable(),
      ),
    ],
  );
}
