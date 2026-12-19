import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class IconSquare extends StatelessWidget {
  const IconSquare({
    super.key,
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) => Container(
    width: 44,
    height: 44,
    decoration: BoxDecoration(
      color: background,
      borderRadius: AppRadius.fieldBorder,
    ),
    child: Icon(icon, size: 22, color: foreground),
  );
}
