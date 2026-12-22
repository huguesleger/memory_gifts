import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_cubit.dart';
import 'package:memory_gifts/features/my_profile/presentation/cubit/my_profile_state.dart';
import 'package:memory_gifts/features/my_profile/presentation/model/info_kind.dart';
import 'package:memory_gifts/features/my_profile/presentation/widgets/info/info_editor.dart';
import 'package:memory_gifts/features/profile/domain/entities/useful_info.dart';
import 'package:memory_gifts/features/useful_info/presentation/useful_info_editing.dart';

Future<void> showInfoSheet(BuildContext context, InfoKind kind) =>
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      builder: (_) => BlocProvider.value(
        value: context.read<MyProfileCubit>(),
        child: _InfoSheet(kind: kind),
      ),
    );

class _InfoSheet extends StatefulWidget {
  const _InfoSheet({required this.kind});

  final InfoKind kind;

  @override
  State<_InfoSheet> createState() => _InfoSheetState();
}

class _InfoSheetState extends State<_InfoSheet> with UsefulInfoEditing {
  late UsefulInfo _draft = context.read<MyProfileCubit>().state.usefulInfo;

  @override
  UsefulInfo get usefulInfo => _draft;

  @override
  void editUsefulInfo(UsefulInfo info) => setState(() => _draft = info);

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<MyProfileCubit, MyProfileState>(
        listenWhen: (previous, current) => current.status is InfoSaved,
        listener: (context, _) => Navigator.of(context).pop(),
        builder: (context, state) => Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            0,
            24,
            MediaQuery.viewInsetsOf(context).bottom + AppSpacing.l,
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  spacing: AppSpacing.m - 2,
                  children: [
                    IconSquare(
                      icon: widget.kind.icon,
                      background: widget.kind.colors.$1,
                      foreground: widget.kind.colors.$2,
                    ),
                    Expanded(
                      child: Text(
                        widget.kind.title,
                        style: AppTypo.sectionTitle.copyWith(fontSize: 20),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.l),
                InfoEditor(kind: widget.kind, info: _draft, editor: this),
                const SizedBox(height: AppSpacing.l),
                AppButton.primary(
                  label: t.myProfile.save,
                  isLoading: state.isSavingInfo,
                  onPressed: state.isSavingInfo
                      ? const None()
                      : Some(
                          () => context.read<MyProfileCubit>().saveUsefulInfo(
                            _draft,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      );
}
