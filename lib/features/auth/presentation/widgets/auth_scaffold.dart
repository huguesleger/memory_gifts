import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_header.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.violet600,
    body: SafeArea(
      bottom: false,
      child: Column(
        children: [
          AuthHeader(title: title, subtitle: subtitle),
          Expanded(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(AppRadius.hero),
                ),
              ),
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.l,
                  AppSpacing.xl,
                  AppSpacing.l,
                  AppSpacing.l + MediaQuery.paddingOf(context).bottom,
                ),
                child: child,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
