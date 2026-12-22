import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_button.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';

class TagInput extends StatefulWidget {
  const TagInput({super.key, required this.hint, required this.onAdd});

  final String hint;
  final ValueChanged<String> onAdd;

  @override
  State<TagInput> createState() => _TagInputState();
}

class _TagInputState extends State<TagInput> {
  final TextEditingController _controller = TextEditingController();

  bool get _canAdd => _controller.text.trim().isNotEmpty;

  void _add() {
    widget.onAdd(_controller.text.trim());
    _controller.clear();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Row(
    spacing: AppSpacing.s + 2,
    children: [
      Expanded(
        child: TextField(
          controller: _controller,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) => _canAdd ? _add() : null,
          style: GoogleFonts.inter(fontSize: 16, color: AppColors.ink),
          decoration: InputDecoration(hintText: widget.hint),
        ),
      ),
      AppButton.tonal(
        label: t.usefulInfo.add,
        isExpanded: false,
        onPressed: _canAdd ? Some(_add) : const None(),
      ),
    ],
  );
}
