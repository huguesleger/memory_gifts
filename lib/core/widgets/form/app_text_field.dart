import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.validate,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.textInputAction = TextInputAction.next,
    this.autofillHints = const [],
  });

  final TextEditingController controller;
  final String label;
  final Option<String> Function(String value) validate;
  final TextInputType keyboardType;
  final bool obscureText;
  final TextInputAction textInputAction;
  final List<String> autofillHints;

  @override
  Widget build(BuildContext context) => TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        textInputAction: textInputAction,
        autofillHints: autofillHints,
        decoration: InputDecoration(labelText: label),
        validator: (value) =>
            validate((value ?? '').trim()).toNullable(),
      );
}
