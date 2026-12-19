import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/code_chip.dart';
import 'package:memory_gifts/features/group/domain/entities/family_group.dart';
import 'package:share_plus/share_plus.dart';

class CodeActions extends StatelessWidget {
  const CodeActions({super.key, required this.group});

  final FamilyGroup group;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: AppButton.primary(
          label: t.family.group.share,
          icon: const Some(Icon(LucideIcons.share2, size: 20)),
          onPressed: Some(_share),
        ),
      ),
      const SizedBox(width: AppSpacing.m - 4),
      Expanded(
        child: AppButton.outline(
          label: t.family.group.copy,
          icon: const Some(Icon(LucideIcons.copy, size: 20)),
          onPressed: Some(() => copyCode(context, group.code)),
        ),
      ),
    ],
  );

  Future<void> _share() => SharePlus.instance.share(
    ShareParams(
      text: t.family.group.shareMessage(name: group.name, code: group.code),
    ),
  );
}
