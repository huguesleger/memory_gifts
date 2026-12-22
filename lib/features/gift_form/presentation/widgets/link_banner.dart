import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:google_fonts/google_fonts.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';
import 'package:memory_gifts/features/gift_form/presentation/cubit/gift_form_cubit.dart';
import 'package:memory_gifts/features/gift_form/presentation/widgets/link_input.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';

class LinkBanner extends StatefulWidget {
  const LinkBanner({super.key, required this.initialUrl});

  final String initialUrl;

  @override
  State<LinkBanner> createState() => _LinkBannerState();
}

class _LinkBannerState extends State<LinkBanner> {
  late final TextEditingController _controller = TextEditingController(
    text: displayLink(widget.initialUrl),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _apply(String text) => extractLink(text).match(
    () => showInfo(context, t.giftForm.noLinkPasted),
    (url) {
      _controller.text = displayLink(url);
      context.read<GiftFormCubit>().applyLink(url);
    },
  );

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (mounted) _apply(Option.fromNullable(data?.text).getOrElse(() => ''));
  }

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
    decoration: BoxDecoration(
      color: AppColors.violet600,
      borderRadius: AppRadius.heroBorder,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t.giftForm.linkBannerTitle,
          style: GoogleFonts.outfit(
            fontSize: 19,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
          ),
        ),
        Text(
          t.giftForm.linkBannerSubtitle,
          style: GoogleFonts.inter(
            fontSize: 13,
            color: AppColors.white.withValues(alpha: 0.75),
          ),
        ),
        const SizedBox(height: AppSpacing.m - 2),
        LinkInput(
          controller: _controller,
          onChanged: context.read<GiftFormCubit>().changeUrl,
          onSubmitted: _apply,
          onPaste: _paste,
        ),
      ],
    ),
  );
}
