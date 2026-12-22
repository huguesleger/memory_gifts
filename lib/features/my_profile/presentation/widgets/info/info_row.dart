import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/info_kind.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/profile_texts.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/useful_info/presentation/color_catalog.dart';
import 'package:memory_gifts/features/useful_info/presentation/widgets/color_dot.dart';

class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key,
    required this.kind,
    required this.info,
    required this.onTap,
  });

  final InfoKind kind;
  final UsefulInfo info;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final summary = infoSummary(kind, info);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Row(
          spacing: AppSpacing.m - 2,
          children: [
            IconSquare(
              icon: kind.icon,
              background: kind.colors.$1,
              foreground: kind.colors.$2,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    kind.title,
                    style: AppTypo.itemTitle.copyWith(fontSize: 16.5),
                  ),
                  Row(
                    spacing: AppSpacing.xs + 2,
                    children: [
                      if (kind is ColorsInfo)
                        for (final key in info.colors.take(3))
                          ...catalogColor(key).match(
                            () => const <Widget>[],
                            (color) => [ColorDot(color: color, size: 18)],
                          ),
                      Expanded(
                        child: Text(
                          summary.isEmpty ? '+ ${t.usefulInfo.add}' : summary,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: summary.isEmpty
                              ? GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.violet600,
                                )
                              : AppTypo.body.copyWith(fontSize: 15),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(
              LucideIcons.chevronRight,
              size: 20,
              color: AppColors.violet300,
            ),
          ],
        ),
      ),
    );
  }
}
