import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class FieldMessage extends StatelessWidget {
  const FieldMessage({super.key, required this.text, this.isError = false});

  final String text;
  final bool isError;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: GoogleFonts.inter(
      fontSize: isError ? 13 : 13.5,
      color: isError ? AppColors.error : AppColors.ink2,
    ),
  );
}
