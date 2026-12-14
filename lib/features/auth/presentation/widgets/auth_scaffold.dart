import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_header.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_illustration.dart';
import 'package:memory_gifts/features/auth/presentation/widgets/auth_sheet.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.children,
    this.illustration = const None(),
    this.canGoBack = false,
  });

  final List<Widget> children;
  final Option<AuthIllustration> illustration;
  final bool canGoBack;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ColoredBox(
                  color: AppColors.violet600,
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: AuthSheet.radius),
                      child: AuthHeader(
                        illustration: illustration,
                        canGoBack: canGoBack,
                      ),
                    ),
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -AuthSheet.radius),
                  child: AuthSheet(children: children),
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.paddingOf(context).top,
            child: const ColoredBox(color: AppColors.violet600),
          ),
        ],
      ),
    ),
  );
}
