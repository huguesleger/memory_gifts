import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

Future<void> showMoreSheet(
  BuildContext context, {
  required VoidCallback onEdit,
  required VoidCallback onDelete,
}) => showModalBottomSheet<void>(
  context: context,
  showDragHandle: true,
  builder: (sheetContext) {
    void run(VoidCallback action) {
      Navigator.of(sheetContext).pop();
      action();
    }

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(LucideIcons.pencil),
            title: Text(t.giftDetail.edit),
            onTap: () => run(onEdit),
          ),
          ListTile(
            leading: const Icon(LucideIcons.trash2, color: AppColors.error),
            title: Text(
              t.giftDetail.delete,
              style: const TextStyle(color: AppColors.error),
            ),
            onTap: () => run(onDelete),
          ),
        ],
      ),
    );
  },
);
