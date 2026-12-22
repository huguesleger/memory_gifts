import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/field_message.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/section_label.dart';

class FormSection extends StatelessWidget {
  const FormSection({
    super.key,
    required this.label,
    required this.child,
    this.tag = const None(),
    this.error = const None(),
    this.hint = const None(),
    this.isTagAccent = false,
    this.isRequired = false,
  });

  final String label;
  final Widget child;
  final Option<String> tag;
  final Option<String> error;
  final Option<String> hint;
  final bool isTagAccent;
  final bool isRequired;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SectionLabel(
        label: label,
        tag: tag,
        isAccent: isTagAccent,
        isRequired: isRequired,
      ),
      const SizedBox(height: AppSpacing.m - 4),
      child,
      ...[
        error.map((text) => FieldMessage(text: text, isError: true)),
        hint.map((text) => FieldMessage(text: text)),
      ].expand(
        (line) => line.match(
          () => const <Widget>[],
          (widget) => [const SizedBox(height: AppSpacing.s), widget],
        ),
      ),
    ],
  );
}
