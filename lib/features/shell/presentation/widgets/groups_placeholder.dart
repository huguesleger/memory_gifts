import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/features/session/presentation/cubit/session_cubit.dart';
import 'package:memory_gifts/features/shell/presentation/widgets/tab_placeholder.dart';

class GroupsPlaceholder extends StatelessWidget {
  const GroupsPlaceholder({super.key});

  @override
  Widget build(BuildContext context) => TabPlaceholder(
    icon: LucideIcons.users,
    title: t.shell.groupsTitle,
    message: t.shell.groupsMessage,
    action: Some(
      AppButton.outline(
        label: t.common.signOut,
        onPressed: Some(context.read<SessionCubit>().signOut),
      ),
    ),
  );
}
