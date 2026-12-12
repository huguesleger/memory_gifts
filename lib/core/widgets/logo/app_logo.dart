import 'package:flutter/material.dart';

sealed class LogoTone {
  const LogoTone();

  String get asset => switch (this) {
        LogoPrimary() => 'assets/logo/logo_primary.png',
        LogoWhite() => 'assets/logo/logo_white.png',
      };
}

final class LogoPrimary extends LogoTone {
  const LogoPrimary();
}

final class LogoWhite extends LogoTone {
  const LogoWhite();
}

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.tone = const LogoPrimary(), this.height = 64});

  final LogoTone tone;
  final double height;

  @override
  Widget build(BuildContext context) => Image.asset(
        tone.asset,
        height: height,
        fit: BoxFit.contain,
        semanticLabel: 'MemoryGifts',
      );
}
