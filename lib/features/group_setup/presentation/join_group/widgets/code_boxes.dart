import 'package:flutter/material.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/widgets/code_box.dart';

class CodeBoxes extends StatelessWidget {
  const CodeBoxes({super.key, required this.code, required this.isFocused});

  final String code;
  final bool isFocused;

  @override
  Widget build(BuildContext context) => Row(
    children: List.generate(
      GroupRepository.codeLength,
      (index) => Expanded(
        child: Padding(
          padding: EdgeInsets.only(left: index == 0 ? 0 : AppSpacing.s),
          child: CodeBox(
            character: index < code.length ? code[index] : '',
            isActive:
                isFocused &&
                index == code.length.clamp(0, GroupRepository.codeLength - 1),
          ),
        ),
      ),
    ),
  );
}
