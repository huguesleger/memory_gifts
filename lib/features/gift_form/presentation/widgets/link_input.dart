import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class LinkInput extends StatelessWidget {
  const LinkInput({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
    required this.onPaste,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onPaste;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(AppSpacing.m, 6, 6, 6),
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: AppRadius.fieldBorder,
    ),
    child: Row(
      spacing: AppSpacing.s + 2,
      children: [
        const Icon(LucideIcons.link, size: 20, color: AppColors.ink2),
        Expanded(
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            onSubmitted: onSubmitted,
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.go,
            textCapitalization: TextCapitalization.none,
            autocorrect: false,
            style: GoogleFonts.inter(fontSize: 16, color: AppColors.ink),
            decoration: InputDecoration(
              hintText: t.giftForm.linkHint,
              isDense: true,
              filled: false,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
        AppButton.tonal(
          label: t.giftForm.paste,
          isExpanded: false,
          onPressed: Some(onPaste),
        ),
      ],
    ),
  );
}
