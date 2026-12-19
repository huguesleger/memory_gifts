import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/selected_badge.dart';

class RecipientChip extends StatelessWidget {
  const RecipientChip({
    super.key,
    required this.avatar,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.caption = const None(),
  });

  static const double avatarSize = 58;

  final Widget avatar;
  final String label;
  final Option<String> caption;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: isSelected,
    child: InkWell(
      onTap: onTap,
      borderRadius: AppRadius.fieldBorder,
      child: SizedBox(
        width: 76,
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.violet600
                          : Colors.transparent,
                      width: 2.5,
                    ),
                  ),
                  child: avatar,
                ),
                if (isSelected)
                  const Positioned(right: 0, bottom: 0, child: SelectedBadge()),
              ],
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? AppColors.violet600 : AppColors.ink2,
              ),
            ),
            ...caption.match(
              () => const <Widget>[],
              (text) => [
                Text(
                  text,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.ink2.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
