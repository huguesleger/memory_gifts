import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class AuthorActions extends StatelessWidget {
  const AuthorActions({
    super.key,
    required this.onEdit,
    required this.onDelete,
    required this.isDeleting,
  });

  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final bool isDeleting;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: AppButton.outlineAccent(
          label: t.giftDetail.edit,
          isCompact: false,
          icon: const Some(Icon(LucideIcons.pencil, size: 20)),
          onPressed: isDeleting ? const None() : Some(onEdit),
        ),
      ),
      const SizedBox(width: AppSpacing.m - 2),
      Expanded(
        child: AppButton.outlineDanger(
          label: t.giftDetail.delete,
          icon: const Some(Icon(LucideIcons.trash2, size: 20)),
          isLoading: isDeleting,
          onPressed: isDeleting ? const None() : Some(onDelete),
        ),
      ),
    ],
  );
}
