import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';

sealed class InfoKind {
  const InfoKind();

  static const List<InfoKind> all = [
    SizesInfo(),
    ColorsInfo(),
    AllergiesInfo(),
    OwnedInfo(),
  ];

  IconData get icon => switch (this) {
    SizesInfo() => LucideIcons.shirt,
    ColorsInfo() => LucideIcons.palette,
    AllergiesInfo() => LucideIcons.triangleAlert,
    OwnedInfo() => LucideIcons.package,
  };

  (Color, Color) get colors => switch (this) {
    SizesInfo() => (AppColors.violet100, AppColors.violet600),
    ColorsInfo() => (AppColors.pinkLight, AppColors.pinkDark),
    AllergiesInfo() => (AppColors.apricotLight, AppColors.apricotDark),
    OwnedInfo() => (AppColors.mint, AppColors.mintDark),
  };

  String get title => switch (this) {
    SizesInfo() => t.usefulInfo.ownSizes,
    ColorsInfo() => t.usefulInfo.ownColors,
    AllergiesInfo() => t.usefulInfo.allergiesTitle,
    OwnedInfo() => t.usefulInfo.ownOwned,
  };
}

final class SizesInfo extends InfoKind {
  const SizesInfo();
}

final class ColorsInfo extends InfoKind {
  const ColorsInfo();
}

final class AllergiesInfo extends InfoKind {
  const AllergiesInfo();
}

final class OwnedInfo extends InfoKind {
  const OwnedInfo();
}
