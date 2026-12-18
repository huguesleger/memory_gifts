import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/widgets/feedback/show_failure.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/group_setup/presentation/create_group/create_group_screen.dart';
import 'package:memory_gifts/features/group_setup/presentation/create_group/cubit/create_group_cubit.dart';
import 'package:memory_gifts/features/group_setup/presentation/create_group/cubit/create_group_state.dart';

class CreateGroupPageRoute extends StatelessWidget {
  const CreateGroupPageRoute({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) =>
        CreateGroupCubit(groupRepository: context.read<GroupRepository>()),
    child: BlocConsumer<CreateGroupCubit, CreateGroupState>(
      listenWhen: (_, current) => current.status is CreateGroupFailed,
      listener: (context, state) => switch (state.status) {
        CreateGroupFailed(:final failure) => showFailure(context, failure),
        CreateGroupEditing() || CreateGroupSubmitting() => null,
      },
      builder: (context, state) => CreateGroupScreen(state: state),
    ),
  );
}
