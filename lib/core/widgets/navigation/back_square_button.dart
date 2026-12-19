import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class BackSquareButton extends StatelessWidget {
  const BackSquareButton({super.key});

  @override
  Widget build(BuildContext context) => Tooltip(
    message: t.common.back,
    child: Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.fieldBorder,
        side: const BorderSide(color: AppColors.violet100, width: 1.5),
      ),
      child: InkWell(
        borderRadius: AppRadius.fieldBorder,
        onTap: () => Navigator.of(context).maybePop(),
        child: const SizedBox.square(
          dimension: 52,
          child: Icon(LucideIcons.chevronLeft, color: AppColors.ink),
        ),
      ),
    ),
  );
}
