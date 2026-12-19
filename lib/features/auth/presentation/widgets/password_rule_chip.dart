import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';

class PasswordRuleChip extends StatelessWidget {
  const PasswordRuleChip({
    super.key,
    required this.label,
    required this.checked,
  });

  final String label;
  final bool checked;

  @override
  Widget build(BuildContext context) {
    final Color foreground = checked ? AppColors.mintDark : AppColors.ink2;
    return Semantics(
      checked: checked,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: checked ? AppColors.mint : AppColors.violet50,
          borderRadius: AppRadius.pillBorder,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s + 2,
            vertical: AppSpacing.xs + 1,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.check, size: 14, color: foreground),
              const SizedBox(width: AppSpacing.xs),
              Text(
                label,
                style: AppTypo.body.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: foreground,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
