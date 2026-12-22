import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class SectionLabel extends StatelessWidget {
  const SectionLabel({
    super.key,
    required this.label,
    this.tag = const None(),
    this.isAccent = false,
    this.isRequired = false,
  });

  final String label;
  final Option<String> tag;
  final bool isAccent;
  final bool isRequired;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text.rich(
          TextSpan(
            text: label,
            children: [
              if (isRequired)
                const TextSpan(
                  text: ' *',
                  style: TextStyle(color: AppColors.error),
                ),
            ],
          ),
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
          if (isAccent) ...[
            const Icon(
              LucideIcons.sparkle,
              size: 16,
              color: AppColors.violet600,
            ),
            const SizedBox(width: 6),
          ],
          Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: isAccent ? FontWeight.w600 : FontWeight.w400,
              color: isAccent
                  ? AppColors.violet600
                  : AppColors.ink2.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    ],
  );
}
