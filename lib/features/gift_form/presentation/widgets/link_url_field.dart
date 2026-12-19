import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';

class LinkUrlField extends StatefulWidget {
  const LinkUrlField({
    super.key,
    required this.initialValue,
    required this.onChanged,
  });

  final String initialValue;
  final ValueChanged<String> onChanged;

  @override
  State<LinkUrlField> createState() => _LinkUrlFieldState();
}

class _LinkUrlFieldState extends State<LinkUrlField> {
  late final TextEditingController _controller = TextEditingController(
    text: displayLink(widget.initialValue),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged('');
  }

  @override
  Widget build(BuildContext context) => TextField(
    controller: _controller,
    onChanged: widget.onChanged,
    keyboardType: TextInputType.url,
    textCapitalization: TextCapitalization.none,
    autocorrect: false,
    style: GoogleFonts.inter(fontSize: 16, color: AppColors.ink),
    decoration: InputDecoration(
      hintText: t.giftForm.linkHint,
      prefixIcon: const Padding(
        padding: EdgeInsets.only(left: 18, right: 10),
        child: Icon(LucideIcons.link, size: 22),
      ),
      suffixIcon: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => _controller.text.isEmpty
            ? const SizedBox.shrink()
            : IconButton(
                tooltip: t.giftForm.clearLink,
                onPressed: _clear,
                icon: const Icon(
                  LucideIcons.x,
                  size: 20,
                  color: AppColors.violet300,
                ),
              ),
      ),
    ),
  );
}
