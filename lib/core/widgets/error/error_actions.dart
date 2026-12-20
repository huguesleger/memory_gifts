import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/error/error_content.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';

class ErrorActions extends StatelessWidget {
  const ErrorActions({super.key, required this.action, required this.onRetry});

  final ErrorAction action;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    return Column(
      children: [
        ..._primary(context).match(
          () => const <Widget>[],
          (button) => [button, const SizedBox(height: AppSpacing.m)],
        ),
        if (navigator.canPop())
          AppButton.tonal(
            label: t.common.errorPage.back,
            icon: const Some(Icon(LucideIcons.arrowLeft, size: 20)),
            onPressed: Some(navigator.pop),
          ),
      ],
    );
  }

  Option<Widget> _primary(BuildContext context) => switch (action) {
    RetryAction() => Some(
      AppButton.primary(
        label: t.common.errorPage.retry,
        icon: const Some(Icon(LucideIcons.rotateCw, size: 20)),
        onPressed: Some(onRetry),
      ),
    ),
    ReconnectAction() => Some(
      AppButton.primary(
        label: t.common.errorPage.reconnect,
        icon: const Some(Icon(LucideIcons.logIn, size: 20)),
        onPressed: Some(context.read<SessionCubit>().signOut),
      ),
    ),
    NoAction() => const None(),
  };
}
