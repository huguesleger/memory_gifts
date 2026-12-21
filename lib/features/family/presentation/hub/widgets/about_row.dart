import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/icon_square.dart';
import 'package:memory_gifts/features/family/presentation/hub/widgets/list_row.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AboutRow extends StatelessWidget {
  const AboutRow({super.key});

  @override
  Widget build(BuildContext context) => FutureBuilder<PackageInfo>(
    future: PackageInfo.fromPlatform(),
    builder: (context, snapshot) {
      final version = Option.fromNullable(
        snapshot.data,
      ).map((info) => info.version);
      return ListRow(
        leading: const IconSquare(
          icon: LucideIcons.info,
          background: AppColors.violet100,
          foreground: AppColors.violet600,
        ),
        title: t.family.about,
        trailing: version.map((v) => t.family.version(version: v)),
        onTap: () => showLicensePage(
          context: context,
          applicationName: 'MemoryGifts',
          applicationVersion: version.getOrElse(() => ''),
        ),
      );
    },
  );
}
