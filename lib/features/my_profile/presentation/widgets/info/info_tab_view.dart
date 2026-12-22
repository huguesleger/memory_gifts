import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/info_kind.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/info/info_row.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/info/info_sheet.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';

class InfoTabView extends StatelessWidget {
  const InfoTabView({super.key, required this.info});

  final UsefulInfo info;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        spacing: AppSpacing.s,
        children: [
          const Icon(LucideIcons.eye, size: 18, color: AppColors.ink2),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                t.myProfile.familySees,
                maxLines: 1,
                style: GoogleFonts.inter(fontSize: 14, color: AppColors.ink2),
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: AppSpacing.m),
      Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: AppRadius.cardBorder,
          border: Border.all(color: AppColors.violet100, width: 1.5),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: Column(
            children: [
              for (final (index, kind) in InfoKind.all.indexed) ...[
                if (index > 0)
                  const Divider(height: 1, color: AppColors.violet100),
                InfoRow(
                  kind: kind,
                  info: info,
                  onTap: () => showInfoSheet(context, kind),
                ),
              ],
            ],
          ),
        ),
      ),
    ],
  );
}
