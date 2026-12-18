import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/features/group/domain/repository/group_repository.dart';
import 'package:memory_gifts/features/group_setup/presentation/join_group/widgets/code_boxes.dart';

class GroupCodeInput extends StatefulWidget {
  const GroupCodeInput({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  State<GroupCodeInput> createState() => _GroupCodeInputState();
}

class _GroupCodeInputState extends State<GroupCodeInput> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Stack(
        children: [
          ListenableBuilder(
            listenable: Listenable.merge([_controller, _focusNode]),
            builder: (context, _) => CodeBoxes(
              code: _controller.text,
              isFocused: _focusNode.hasFocus,
            ),
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                autofocus: true,
                showCursor: false,
                autocorrect: false,
                enableSuggestions: false,
                enableInteractiveSelection: false,
                keyboardType: TextInputType.visiblePassword,
                textCapitalization: TextCapitalization.characters,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9]')),
                  LengthLimitingTextInputFormatter(GroupRepository.codeLength),
                  TextInputFormatter.withFunction(
                    (_, value) =>
                        value.copyWith(text: value.text.toUpperCase()),
                  ),
                ],
                onChanged: widget.onChanged,
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: AppSpacing.m - 4),
      Text(
        t.groupSetup.join.hint,
        style: GoogleFonts.inter(fontSize: 14, color: AppColors.ink2),
      ),
    ],
  );
}
