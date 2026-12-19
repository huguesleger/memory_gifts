import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class CheckRow extends StatelessWidget {
  const CheckRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isChecked,
    required this.onTap,
    this.leading = const None(),
  });

  final String title;
  final String subtitle;
  final bool isChecked;
  final VoidCallback onTap;
  final Option<Widget> leading;

  @override
  Widget build(BuildContext context) => Semantics(
    checked: isChecked,
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: isChecked ? AppColors.violet600 : AppColors.white,
                borderRadius: AppRadius.chipBorder,
                border: Border.all(
                  color: isChecked ? AppColors.violet600 : AppColors.violet300,
                  width: 1.5,
                ),
              ),
              child: Opacity(
                opacity: isChecked ? 1 : 0,
                child: const Icon(
                  LucideIcons.check,
                  size: 16,
                  color: AppColors.white,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.m),
            ...leading.match(
              () => const <Widget>[],
              (widget) => [widget, const SizedBox(width: AppSpacing.m - 4)],
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 14.5,
                      color: AppColors.ink2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
