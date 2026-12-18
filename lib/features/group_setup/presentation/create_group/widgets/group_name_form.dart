import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/group_setup/presentation/create_group/cubit/create_group_cubit.dart';
import 'package:memory_gifts/features/group_setup/presentation/create_group/widgets/group_name_field.dart';
import 'package:memory_gifts/features/group_setup/presentation/create_group/widgets/name_suggestions.dart';

class GroupNameForm extends StatefulWidget {
  const GroupNameForm({super.key});

  @override
  State<GroupNameForm> createState() => _GroupNameFormState();
}

class _GroupNameFormState extends State<GroupNameForm> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _select(String suggestion) {
    _controller.value = TextEditingValue(
      text: suggestion,
      selection: TextSelection.collapsed(offset: suggestion.length),
    );
    context.read<CreateGroupCubit>().updateName(suggestion);
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      GroupNameField(
        controller: _controller,
        onChanged: context.read<CreateGroupCubit>().updateName,
      ),
      const SizedBox(height: AppSpacing.l),
      NameSuggestions(onSelected: _select),
    ],
  );
}
