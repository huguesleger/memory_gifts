import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';

class AddIdeaButton extends StatelessWidget {
  const AddIdeaButton({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: t.shell.add,
    child: DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: AppRadius.cardBorder,
        boxShadow: [
          BoxShadow(
            color: AppColors.violet600.withValues(alpha: 0.3),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: AppColors.violet600,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.cardBorder),
        child: InkWell(
          borderRadius: AppRadius.cardBorder,
          // TODO: ouvrir le formulaire d'ajout d'une idée.
          onTap: () => showInfo(context, t.shell.comingSoon),
          child: SizedBox.square(
            dimension: size,
            child: const Icon(
              LucideIcons.plus,
              size: 30,
              color: AppColors.white,
            ),
          ),
        ),
      ),
    ),
  );
}
