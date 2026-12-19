import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/feedback/show_success.dart';

class CodeChip extends StatelessWidget {
  const CodeChip({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: t.family.copyCode(code: code),
    excludeSemantics: true,
    child: Material(
      color: AppColors.violet100,
      borderRadius: AppRadius.fieldBorder,
      child: InkWell(
        borderRadius: AppRadius.fieldBorder,
        onTap: () => copyCode(context, code),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.m - 4,
            vertical: AppSpacing.s,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                code,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: AppColors.violet700,
                ),
              ),
              const SizedBox(width: AppSpacing.s),
              const Icon(
                LucideIcons.copy,
                size: 16,
                color: AppColors.violet700,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

Future<void> copyCode(BuildContext context, String code) =>
    Clipboard.setData(ClipboardData(text: code)).then(
      (_) => context.mounted ? showSuccess(context, t.family.codeCopied) : null,
    );
