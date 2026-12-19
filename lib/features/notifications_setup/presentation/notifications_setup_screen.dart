import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/setup/setup_header_mode.dart';
import 'package:memory_gifts/core/widgets/setup/setup_intro.dart';
import 'package:memory_gifts/core/widgets/setup/setup_note.dart';
import 'package:memory_gifts/core/widgets/setup/setup_step_header.dart';
import 'package:memory_gifts/features/notifications_setup/presentation/cubit/notifications_setup_cubit.dart';
import 'package:memory_gifts/features/notifications_setup/presentation/cubit/notifications_setup_state.dart';
import 'package:memory_gifts/features/notifications_setup/presentation/widgets/notification_benefits.dart';
import 'package:memory_gifts/features/notifications_setup/presentation/widgets/notifications_setup_actions.dart';

class NotificationsSetupScreen extends StatelessWidget {
  const NotificationsSetupScreen({super.key, required this.state});

  final NotificationsSetupState state;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: AppSpacing.paddingAll,
              children: [
                SetupStepHeader(
                  step: 3,
                  total: 3,
                  mode: SetupHeaderSkip(
                    label: t.notificationsSetup.step,
                    onSkip: state is NotificationsSetupRequesting
                        ? const None()
                        : Some(context.read<NotificationsSetupCubit>().skip),
                  ),
                ),
                const SizedBox(height: AppSpacing.l),
                Image.asset(
                  'assets/illustrations/notifications_bell.png',
                  height: 150,
                  excludeFromSemantics: true,
                ),
                const SizedBox(height: AppSpacing.l),
                SetupIntro(
                  title: t.notificationsSetup.title,
                  subtitle: TextSpan(text: t.notificationsSetup.subtitle),
                ),
                const SizedBox(height: AppSpacing.l),
                const NotificationBenefits(),
                const SizedBox(height: AppSpacing.m),
                SetupNote(
                  icon: LucideIcons.settings,
                  text: t.notificationsSetup.note,
                ),
              ],
            ),
          ),
          Padding(
            padding: AppSpacing.paddingAll,
            child: NotificationsSetupActions(state: state),
          ),
        ],
      ),
    ),
  );
}
