import 'package:memory_gifts/core/i18n/translations.g.dart';

sealed class UsefulInfoWording {
  const UsefulInfoWording();

  String get title => switch (this) {
    OwnWording() => t.usefulInfo.ownTitle,
    ChildWording() => t.usefulInfo.childTitle,
  };

  String get subtitle => switch (this) {
    OwnWording() => t.usefulInfo.ownSubtitle,
    ChildWording() => t.usefulInfo.childSubtitle,
  };

  String get sizes => switch (this) {
    OwnWording() => t.usefulInfo.ownSizes,
    ChildWording() => t.usefulInfo.childSizes,
  };

  String get colors => switch (this) {
    OwnWording() => t.usefulInfo.ownColors,
    ChildWording() => t.usefulInfo.childColors,
  };

  String get owned => switch (this) {
    OwnWording() => t.usefulInfo.ownOwned,
    ChildWording() => t.usefulInfo.childOwned,
  };
}

final class OwnWording extends UsefulInfoWording {
  const OwnWording();
}

final class ChildWording extends UsefulInfoWording {
  const ChildWording();
}
