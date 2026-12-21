import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_cubit.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_state.dart';
import 'package:memory_gifts/features/family/presentation/child_form/widgets/delete_child_sheet.dart';

class DeleteChildSection extends StatelessWidget {
  const DeleteChildSection({super.key, required this.state});

  final ChildFormState state;

  @override
  Widget build(BuildContext context) => AppButton.outlineDanger(
    label: t.family.child.delete,
    icon: const Some(Icon(LucideIcons.trash2, size: 20)),
    isLoading: state.isDeleting,
    onPressed: state.isBusy
        ? const None()
        : Some(
            () => showDeleteChildSheet(
              context,
              name: state.name.trim(),
              onConfirm: context.read<ChildFormCubit>().delete,
            ),
          ),
  );
}
