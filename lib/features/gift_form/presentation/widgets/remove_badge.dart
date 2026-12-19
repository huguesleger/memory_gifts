import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

class RemoveBadge extends StatelessWidget {
  const RemoveBadge({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: t.giftForm.removePhoto,
    child: Material(
      color: AppColors.ink,
      shape: const CircleBorder(
        side: BorderSide(color: AppColors.white, width: 3),
      ),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: const SizedBox.square(
          dimension: 36,
          child: Icon(LucideIcons.x, size: 18, color: AppColors.white),
        ),
      ),
    ),
  );
}
