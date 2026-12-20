import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_text_field.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/editor/info_card.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';

class SizesCard extends StatelessWidget {
  const SizesCard({
    super.key,
    required this.info,
    required this.onTop,
    required this.onBottom,
    required this.onShoes,
    required this.title,
  });

  final UsefulInfo info;
  final ValueChanged<String> onTop;
  final ValueChanged<String> onBottom;
  final ValueChanged<String> onShoes;
  final String title;

  Widget _field(String label, String value, ValueChanged<String> onChanged) =>
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTypo.body.copyWith(fontSize: 14.5)),
            const SizedBox(height: AppSpacing.xs + 2),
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
  Widget build(BuildContext context) => InfoCard(
    icon: LucideIcons.shirt,
    colors: (AppColors.violet100, AppColors.violet600),
    title: title,
    child: Row(
      spacing: AppSpacing.s + 2,
      children: [
        _field(t.usefulInfo.top, info.top, onTop),
        _field(t.usefulInfo.bottom, info.bottom, onBottom),
        _field(t.usefulInfo.shoes, info.shoes, onShoes),
      ],
    ),
  );
}
