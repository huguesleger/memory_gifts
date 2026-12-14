import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_message.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';

class SessionErrorScreen extends StatelessWidget {
  const SessionErrorScreen({super.key, required this.failure});

  final Failure failure;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Padding(
        padding: AppSpacing.paddingAll,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              failureMessage(failure),
              style: AppTypo.itemTitle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.l),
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
