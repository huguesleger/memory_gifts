import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_text_field.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/useful_info/presentation/useful_info_editing.dart';

class SizesEditor extends StatelessWidget {
  const SizesEditor({super.key, required this.info, required this.editor});

  final UsefulInfo info;
  final UsefulInfoEditing editor;

  Widget _field(String label, String value, ValueChanged<String> onChanged) =>
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.s,
          children: [
            Text(label, style: AppTypo.body.copyWith(fontSize: 15)),
            FormTextField(
              initialValue: value,
              hint: '',
              textCapitalization: TextCapitalization.characters,
              onChanged: onChanged,
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.m - 4,
    children: [
      Row(
        spacing: AppSpacing.m - 4,
        children: [
          _field(t.usefulInfo.top, info.top, editor.changeTop),
          _field(t.usefulInfo.bottom, info.bottom, editor.changeBottom),
          _field(t.usefulInfo.shoes, info.shoes, editor.changeShoes),
        ],
      ),
      Text(
        t.myProfile.sizesHint,
        style: GoogleFonts.inter(fontSize: 14.5, color: AppColors.ink2),
      ),
    ],
  );
}
