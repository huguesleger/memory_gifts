import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/navigation/square_icon_button.dart';

class BackSquareButton extends StatelessWidget {
  const BackSquareButton({super.key, this.isOnColor = false});

  final bool isOnColor;

  @override
  Widget build(BuildContext context) => isOnColor
      ? SquareIconButton(
          icon: LucideIcons.chevronLeft,
          tooltip: t.common.back,
          background: AppColors.white.withValues(alpha: 0.16),
          foreground: AppColors.white,
          border: Colors.transparent,
          onTap: () => Navigator.of(context).maybePop(),
        )
      : SquareIconButton(
          icon: LucideIcons.chevronLeft,
          tooltip: t.common.back,
          onTap: () => Navigator.of(context).maybePop(),
        );
}
