import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';

class GroupNameField extends StatelessWidget {
  const GroupNameField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        t.groupSetup.create.label,
        style: GoogleFonts.inter(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
      ),
      const SizedBox(height: AppSpacing.s + 2),
      ValueListenableBuilder(
        valueListenable: controller,
        builder: (context, value, _) => TextField(
          controller: controller,
          onChanged: onChanged,
          maxLength: GroupRepository.nameMaxLength,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          style: GoogleFonts.inter(fontSize: 16, color: AppColors.ink),
          decoration: InputDecoration(
            hintText: t.groupSetup.create.hint,
            counterText: '',
            prefixIcon: const Padding(
              padding: EdgeInsets.only(left: 18, right: 10),
              child: Icon(LucideIcons.house, size: 22),
            ),
            suffixText:
                '${value.text.characters.length}/${GroupRepository.nameMaxLength}',
            suffixStyle: GoogleFonts.inter(
              fontSize: 14,
              color: AppColors.ink2.withValues(alpha: 0.75),
            ),
          ),
        ),
      ),
    ],
  );
}
