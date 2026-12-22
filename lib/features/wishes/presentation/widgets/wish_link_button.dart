import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/core/theme/app_spacing.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';
import 'package:url_launcher/url_launcher.dart';

class WishLinkButton extends StatelessWidget {
  const WishLinkButton({super.key, required this.url});

  final String url;

  Future<void> _open(BuildContext context) async {
    final opened = await launchUrl(
      Uri.parse(url.contains('://') ? url : 'https://$url'),
      mode: LaunchMode.externalApplication,
    ).catchError((_) => false);
    if (!opened && context.mounted) showInfo(context, t.giftDetail.linkError);
  }

  @override
  Widget build(BuildContext context) => Tooltip(
    message: t.wishes.openLink,
    child: Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.chipBorder),
      child: InkWell(
        borderRadius: AppRadius.chipBorder,
        onTap: () => _open(context),
        child: const SizedBox.square(
          dimension: 36,
          child: Icon(LucideIcons.link, size: 18, color: AppColors.violet600),
        ),
      ),
    ),
  );
}
