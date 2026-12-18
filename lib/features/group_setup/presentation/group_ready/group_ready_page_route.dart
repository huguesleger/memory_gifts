import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/cubit/group_ready_cubit.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/cubit/group_ready_state.dart';
import 'package:memory_gifts/features/group_setup/presentation/group_ready/group_ready_screen.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';

class GroupReadyPageRoute extends StatelessWidget {
  const GroupReadyPageRoute({super.key, required this.user});

  final AppUser user;

  @override
  Widget build(BuildContext context) => BlocProvider(
    key: ValueKey(user.groupIds.last),
    create: (context) => GroupReadyCubit(
      groupRepository: context.read<GroupRepository>(),
      groupId: user.groupIds.last,
    )..start(),
    child: BlocBuilder<GroupReadyCubit, GroupReadyState>(
      builder: (context, state) => GroupReadyScreen(user: user, state: state),
    ),
  );
}
