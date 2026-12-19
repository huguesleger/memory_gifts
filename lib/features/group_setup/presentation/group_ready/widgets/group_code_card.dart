import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/feedback/show_success.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/widgets/code_tile.dart';

class GroupCodeCard extends StatelessWidget {
  const GroupCodeCard({super.key, required this.code});

  final String code;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(
      AppSpacing.m,
      AppSpacing.s,
      AppSpacing.m,
      AppSpacing.m + 2,
    ),
    decoration: BoxDecoration(
      color: AppColors.violet100,
      borderRadius: AppRadius.cardBorder,
    ),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                t.groupSetup.ready.codeLabel,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.violet700,
                ),
              ),
            ),
            TextButton.icon(
              onPressed: () => _copy(context),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.violet700,
                textStyle: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              icon: const Icon(LucideIcons.copy, size: 20),
              label: Text(t.groupSetup.ready.copy),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Row(
          children: code.characters
              .toList()
              .asMap()
              .entries
              .map(
                (entry) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: entry.key == 0 ? 0 : AppSpacing.s,
                    ),
                    child: CodeTile(character: entry.value),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    ),
  );

  Future<void> _copy(BuildContext context) =>
      Clipboard.setData(ClipboardData(text: code)).then(
        (_) => context.mounted
            ? showSuccess(context, t.groupSetup.ready.copied)
            : null,
      );
}
