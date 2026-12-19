import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';
import 'package:memory_gifts/features/gift_detail/presentation/widgets/info_card.dart';
import 'package:url_launcher/url_launcher.dart';

class LinkCard extends StatelessWidget {
  const LinkCard({super.key, required this.url});

  final String url;

  Uri get _uri => Uri.parse(url.contains('://') ? url : 'https://$url');

  String get _display =>
      url.replaceFirst(RegExp(r'^https?://'), '').replaceFirst('www.', '');

  String get _site => Option.of(
    _uri.host.replaceFirst('www.', ''),
  ).filter((host) => host.isNotEmpty).getOrElse(() => _display);

  Future<void> _open(BuildContext context) async {
    final opened = await launchUrl(
      _uri,
      mode: LaunchMode.externalApplication,
    ).catchError((_) => false);
    if (!opened && context.mounted) showInfo(context, t.giftDetail.linkError);
  }

  @override
  Widget build(BuildContext context) => Semantics(
    link: true,
    label: t.giftDetail.openLink,
    child: InfoCard(
      icon: LucideIcons.link,
      iconBackground: AppColors.violet100,
      iconColor: AppColors.violet600,
      onTap: Some(() => _open(context)),
      trailing: const Some(
        Icon(LucideIcons.squareArrowOutUpRight, color: AppColors.ink2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.giftDetail.seeOn(site: _site),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: AppColors.ink,
            ),
          ),
          Text(
            _display,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
              fontSize: 14.5,
              color: AppColors.ink2.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    ),
  );
}
