import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_status.dart';

class TileChip extends StatelessWidget {
  const TileChip({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
    this.icon = const None(),
  });

  TileChip.status({super.key, required this.label, required AppStatus status})
    : background = status.background,
      foreground = status.foreground,
      icon = status.icon;

  final String label;
  final Color background;
  final Color foreground;
  final Option<IconData> icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: background,
      borderRadius: AppRadius.chipBorder,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.xs + 2,
      children: [
        ...icon.match(
          () => const <Widget>[],
          (data) => [Icon(data, size: 16, color: foreground)],
        ),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ),
        ),
      ],
    ),
  );
}
