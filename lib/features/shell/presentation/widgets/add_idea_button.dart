import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';

class AddIdeaButton extends StatelessWidget {
  const AddIdeaButton({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
    child: Tooltip(
      message: t.shell.add,
      child: Material(
        color: AppColors.violet600,
        borderRadius: BorderRadius.circular(18),
        elevation: 0,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          // TODO: ouvrir le formulaire d'ajout d'une idée.
          onTap: () => showInfo(context, t.shell.comingSoon),
          child: const SizedBox.square(
            dimension: 56,
            child: Icon(LucideIcons.plus, size: 30, color: AppColors.white),
          ),
        ),
      ),
    ),
  );
}
