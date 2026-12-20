import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

sealed class InfoTagTone {
  const InfoTagTone();
}

final class WarningTone extends InfoTagTone {
  const WarningTone();
}

final class OwnedTone extends InfoTagTone {
  const OwnedTone();
}

class InfoTag extends StatelessWidget {
  const InfoTag({
    super.key,
    required this.label,
    required this.tone,
    this.leading = const None(),
    this.onRemove = const None(),
    this.isCompact = false,
  });

  final String label;
  final InfoTagTone tone;
  final Option<IconData> leading;
  final Option<VoidCallback> onRemove;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (tone) {
      WarningTone() => (AppColors.apricotLight, AppColors.apricotDark),
      OwnedTone() => (AppColors.mint, AppColors.mintDark),
    };
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 10 : 14,
        vertical: isCompact ? 6 : 8,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.chipBorder,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.xs + 2,
        children: [
          ...leading.match(
            () => const <Widget>[],
            (icon) => [
              Icon(icon, size: isCompact ? 15 : 16, color: foreground),
            ],
          ),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                fontSize: isCompact ? 14 : 15,
                fontWeight: FontWeight.w600,
                color: foreground,
              ),
            ),
          ),
          ...onRemove.match(
            () => const <Widget>[],
            (remove) => [
              GestureDetector(
                onTap: remove,
                behavior: HitTestBehavior.opaque,
                child: Icon(LucideIcons.x, size: 16, color: foreground),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
