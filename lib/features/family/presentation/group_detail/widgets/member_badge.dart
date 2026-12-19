import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class MemberBadge extends StatelessWidget {
  const MemberBadge({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
    this.icon = const None(),
  });

  final String label;
  final Color background;
  final Color foreground;
  final Option<IconData> icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: background,
      borderRadius: AppRadius.chipBorder,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...icon.match(
          () => const <Widget>[],
          (data) => [
            Icon(data, size: 14, color: foreground),
            const SizedBox(width: AppSpacing.xs),
          ],
        ),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: foreground,
          ),
        ),
      ],
    ),
  );
}
