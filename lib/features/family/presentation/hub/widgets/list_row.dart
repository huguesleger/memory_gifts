import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class ListRow extends StatelessWidget {
  const ListRow({
    super.key,
    required this.leading,
    required this.title,
    required this.onTap,
    this.subtitle = const None(),
    this.detail = const None(),
    this.trailing = const None(),
    this.trailingIcon = const None(),
    this.titleColor = AppColors.ink,
    this.hasChevron = true,
  });

  final Widget leading;
  final String title;
  final VoidCallback onTap;
  final Option<String> subtitle;
  final Option<String> detail;
  final Option<String> trailing;
  final Option<Widget> trailingIcon;
  final Color titleColor;
  final bool hasChevron;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      child: Row(
        children: [
          leading,
          const SizedBox(width: AppSpacing.m - 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: titleColor,
                  ),
                ),
                for (final text in [
                  ...subtitle.match(() => const <String>[], (v) => [v]),
                  ...detail.match(() => const <String>[], (v) => [v]),
                ])
                  Text(
                    text,
                    style: GoogleFonts.inter(
                      fontSize: 14.5,
                      color: AppColors.ink2,
                    ),
                  ),
              ],
            ),
          ),
          ...trailing.match(
            () => const <Widget>[],
            (text) => [
              Text(
                text,
                style: GoogleFonts.inter(fontSize: 15, color: AppColors.ink2),
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
          ),
          ...trailingIcon.match(() => const <Widget>[], (icon) => [icon]),
          if (hasChevron)
            const Icon(LucideIcons.chevronRight, color: AppColors.violet300),
        ],
      ),
    ),
  );
}
