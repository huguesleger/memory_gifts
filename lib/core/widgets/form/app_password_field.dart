import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:memory_gifts/core/widgets/form/app_text_field.dart';

class AppPasswordField extends StatefulWidget {
  const AppPasswordField({
    super.key,
    required this.controller,
    required this.label,
    required this.validate,
    required this.autofillHints,
    this.textInputAction = TextInputAction.done,
    this.onSubmitted = const None(),
  });

  final TextEditingController controller;
  final String label;
  final Option<String> Function(String value) validate;
  final List<String> autofillHints;
  final TextInputAction textInputAction;
  final Option<VoidCallback> onSubmitted;

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) => AppTextField(
    controller: widget.controller,
    label: widget.label,
    validate: widget.validate,
    icon: const Some(Icons.lock_outline_rounded),
    obscureText: _hidden,
    textInputAction: widget.textInputAction,
    autofillHints: widget.autofillHints,
    onSubmitted: widget.onSubmitted,
    trailing: Some(
      IconButton(
        onPressed: () => setState(() => _hidden = !_hidden),
        icon: Icon(
          _hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        ),
      ),
    ),
  );
}
