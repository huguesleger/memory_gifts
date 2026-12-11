import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/profile_setup/presentation/cubit/profile_setup_cubit.dart';

class NameField extends StatelessWidget {
  const NameField({super.key, required this.initialValue});

  final String initialValue;

  @override
  Widget build(BuildContext context) => TextFormField(
        initialValue: initialValue,
        textCapitalization: TextCapitalization.words,
        autofillHints: const [AutofillHints.givenName],
        decoration: InputDecoration(labelText: t.profileSetup.name),
        onChanged: context.read<ProfileSetupCubit>().updateName,
      );
}
