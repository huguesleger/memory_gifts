import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/cubit/join_group_cubit.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/cubit/join_group_state.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/join_group_screen.dart';

class JoinGroupPageRoute extends StatelessWidget {
  const JoinGroupPageRoute({super.key, this.isOnboarding = true});

  final bool isOnboarding;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) =>
        JoinGroupCubit(groupRepository: context.read<GroupRepository>()),
    child: BlocConsumer<JoinGroupCubit, JoinGroupState>(
      listenWhen: (_, current) =>
          current.status is JoinGroupFailed ||
          (!isOnboarding && current.status is JoinGroupDone),
      listener: (context, state) => switch (state.status) {
        JoinGroupFailed(:final failure) => showFailure(context, failure),
        JoinGroupDone() => Navigator.of(context).pop(),
        JoinGroupEditing() || JoinGroupSubmitting() => null,
      },
      builder: (context, state) =>
          JoinGroupScreen(state: state, isOnboarding: isOnboarding),
    ),
  );
}
