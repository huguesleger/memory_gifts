import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class SectionLabel extends StatelessWidget {
  const SectionLabel({super.key, required this.label, this.tag = const None()});

  final String label;
  final Option<String> tag;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.ink,
          ),
        ),
      ),
      ...tag.match(
        () => const <Widget>[],
        (text) => [
          Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.ink2.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    ],
  );
}
