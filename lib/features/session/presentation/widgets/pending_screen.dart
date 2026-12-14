import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/core/widgets/logo/app_logo.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';

class PendingScreen extends StatelessWidget {
  const PendingScreen({super.key, required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: AppSpacing.paddingAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppLogo(),
            const SizedBox(height: AppSpacing.xl),
            Text(title, style: AppTypo.displayTitle),
            const SizedBox(height: AppSpacing.s),
            Text(message, style: AppTypo.body),
            const Spacer(),
            AppButton.tonal(
              label: t.common.signOut,
              onPressed: Some(context.read<SessionCubit>().signOut),
            ),
          ],
        ),
      ),
    ),
  );
}
