import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/setup/setup_intro.dart';

class TabPlaceholder extends StatelessWidget {
  const TabPlaceholder({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action = const None(),
  });

  final IconData icon;
  final String title;
  final String message;
  final Option<Widget> action;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Center(
      child: Padding(
        padding: AppSpacing.paddingAll,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.violet100,
                borderRadius: AppRadius.fieldBorder,
              ),
              child: Icon(icon, size: 34, color: AppColors.violet600),
            ),
            const SizedBox(height: AppSpacing.l),
            SetupIntro(
              title: title,
              subtitle: TextSpan(text: message),
              textAlign: TextAlign.center,
            ),
            ...action.match(
              () => const <Widget>[],
              (action) => [const SizedBox(height: AppSpacing.xl), action],
            ),
          ],
        ),
      ),
    ),
  );
}
