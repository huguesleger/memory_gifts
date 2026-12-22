import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class FormTextField extends StatelessWidget {
  const FormTextField({
    super.key,
    required this.initialValue,
    required this.hint,
    required this.onChanged,
    this.hasError = false,
    this.icon = const None(),
    this.suffix = const None(),
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.sentences,
    this.autofocus = false,
  });

  final String initialValue;
  final String hint;
  final ValueChanged<String> onChanged;
  final bool hasError;
  final Option<IconData> icon;
  final Option<String> suffix;
  final int maxLines;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).inputDecorationTheme;
    return TextFormField(
      initialValue: initialValue,
      onChanged: onChanged,
      autofocus: autofocus,
      minLines: maxLines,
      maxLines: maxLines,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      style: GoogleFonts.inter(fontSize: 16, color: AppColors.ink),
      decoration: InputDecoration(
        hintText: hint,
        contentPadding: suffix
            .map((_) => const EdgeInsets.fromLTRB(16, 17, 8, 17))
            .toNullable(),
        suffixIconConstraints: suffix
            .map((_) => const BoxConstraints())
            .toNullable(),
        enabledBorder: hasError ? theme.errorBorder : theme.enabledBorder,
        focusedBorder: hasError
            ? theme.focusedErrorBorder
            : theme.focusedBorder,
        prefixIcon: icon
            .map(
              (data) => Padding(
                padding: const EdgeInsets.only(left: 18, right: 10),
                child: Icon(data, size: 22),
              ),
            )
            .toNullable(),
        suffixIcon: suffix
            .map(
              (text) => Padding(
                padding: const EdgeInsets.only(right: 14),
                child: Center(
                  widthFactor: 1,
                  child: Text(
                    text,
                    style: GoogleFonts.inter(
                      fontSize: 17,
                      color: AppColors.ink,
                    ),
                  ),
                ),
              ),
            )
            .toNullable(),
      ),
    );
  }
}
