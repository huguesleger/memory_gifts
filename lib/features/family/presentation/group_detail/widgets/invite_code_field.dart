import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/code_chip.dart';

class InviteCodeField extends StatelessWidget {
  const InviteCodeField({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: t.family.copyCode(code: code),
    excludeSemantics: true,
    child: Material(
      color: AppColors.white,
      borderRadius: AppRadius.fieldBorder,
      child: InkWell(
        borderRadius: AppRadius.fieldBorder,
        onTap: () => copyCode(context, code),
        child: SizedBox(
          height: 52,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
            child: Row(
              children: [
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      code,
                      maxLines: 1,
                      style: GoogleFonts.inter(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 4,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.s),
                const Icon(
                  LucideIcons.copy,
                  size: 20,
                  color: AppColors.violet600,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
