import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/navigation/back_square_button.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_cubit.dart';
import 'package:memory_gifts/features/family/presentation/child_form/cubit/child_form_state.dart';
import 'package:memory_gifts/features/family/presentation/child_form/widgets/child_groups_card.dart';
import 'package:memory_gifts/features/family/presentation/child_form/widgets/child_photo_picker.dart';
import 'package:memory_gifts/features/family/presentation/child_form/widgets/other_parent_picker.dart';
import 'package:memory_gifts/features/family/presentation/child_form/widgets/save_child_bar.dart';
import 'package:memory_gifts/features/family/presentation/widgets/screen_title.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_section.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/form_text_field.dart';
import 'package:memory_gifts/features/profile_setup/presentation/widgets/birthday_field.dart';

class ChildFormScreen extends StatelessWidget {
  const ChildFormScreen({super.key, required this.state, required this.uid});

  final ChildFormState state;
  final String uid;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChildFormCubit>();
    return Scaffold(
      backgroundColor: AppColors.violet50,
      bottomNavigationBar: SaveChildBar(state: state),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            20,
            AppSpacing.s,
            20,
            AppSpacing.l,
          ),
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: BackSquareButton(),
            ),
            const SizedBox(height: AppSpacing.m),
            ScreenTitle(
              title: state.isEditing
                  ? t.family.child.editTitle
                  : t.family.child.addTitle,
              subtitle: Some(t.family.child.intro),
            ),
            const SizedBox(height: AppSpacing.l),
            ChildPhotoPicker(state: state),
            const SizedBox(height: AppSpacing.m),
            FormSection(
              label: t.family.child.name,
              child: FormTextField(
                initialValue: state.name,
                hint: t.family.child.nameHint,
                textCapitalization: TextCapitalization.words,
                onChanged: cubit.updateName,
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            BirthdayField(
              label: t.family.child.birthday,
              birthday: state.birthday,
              onPicked: cubit.updateBirthday,
              defaultAge: 0,
            ),
            ...state.circle.match(
              () => const [
                Padding(
                  padding: EdgeInsets.all(AppSpacing.xl),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
              (circle) => [
                const SizedBox(height: AppSpacing.l),
                OtherParentPicker(
                  adults: circle.people
                      .where((p) => !p.isChild && p.id != uid)
                      .toList(),
                  selected: state.otherParentId,
                ),
                const SizedBox(height: AppSpacing.l),
                ChildGroupsCard(
                  groups: circle.groups,
                  selected: state.groupIds,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
