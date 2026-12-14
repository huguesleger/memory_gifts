import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.hint,
    required this.validate,
    this.icon = const None(),
    this.trailing = const None(),
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.none,
    this.obscureText = false,
    this.textInputAction = TextInputAction.next,
    this.autofillHints = const [],
    this.onSubmitted = const None(),
  });

  final TextEditingController controller;
  final String hint;
  final Option<String> Function(String value) validate;
  final Option<IconData> icon;
  final Option<Widget> trailing;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;
  final bool obscureText;
  final TextInputAction textInputAction;
  final List<String> autofillHints;
  final Option<VoidCallback> onSubmitted;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    keyboardType: keyboardType,
    textCapitalization: textCapitalization,
    obscureText: obscureText,
    textInputAction: textInputAction,
    autofillHints: autofillHints,
    onFieldSubmitted: (_) => onSubmitted.map((submit) => submit()),
    decoration: InputDecoration(
      hintText: hint,
      prefixIcon: icon
          .map(
            (data) => Padding(
              padding: const EdgeInsets.only(left: 18, right: 10),
              child: Icon(data, size: 22),
            ),
          )
          .toNullable(),
      suffixIcon: trailing
          .map(
            (widget) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: widget,
            ),
          )
          .toNullable(),
    ),
    validator: (value) => validate((value ?? '').trim()).toNullable(),
  );
}
