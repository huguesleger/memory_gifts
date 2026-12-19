import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/notifications_setup/presentation/cubit/notifications_setup_cubit.dart';
import 'package:memory_gifts/features/notifications_setup/presentation/cubit/notifications_setup_state.dart';

class NotificationsSetupActions extends StatelessWidget {
  const NotificationsSetupActions({super.key, required this.state});

  final NotificationsSetupState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationsSetupCubit>();
    final isRequesting = state is NotificationsSetupRequesting;
    return Column(
      children: [
        AppButton.primary(
          label: t.notificationsSetup.enable,
          isLoading: isRequesting,
          onPressed: Some(cubit.enable),
        ),
        const SizedBox(height: AppSpacing.m),
        AppButton.tonal(
          label: t.notificationsSetup.notNow,
          onPressed: isRequesting ? const None() : Some(cubit.skip),
        ),
      ],
    );
  }
}
