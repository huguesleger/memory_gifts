import 'package:flutter/material.dart';

class AppSpacing {
  static const double xs = 4;
  static const double s = 8;
  static const double m = 16;
  static const double l = 24;
  static const double xl = 32;
  static const double page = 20;

  static const EdgeInsets paddingHorizontal = EdgeInsets.symmetric(
    horizontal: page,
  );
  static const EdgeInsets paddingVertical = EdgeInsets.symmetric(vertical: 16);
  static const EdgeInsets paddingAll = EdgeInsets.all(page);
}

class AppRadius {
  static const double hero = 28;
  static const double card = 24;
  static const double field = 14;
  static const double chip = 10;
  static const double pill = 999;

  static final BorderRadius heroBorder = BorderRadius.circular(hero);
  static final BorderRadius cardBorder = BorderRadius.circular(card);
  static final BorderRadius fieldBorder = BorderRadius.circular(field);
  static final BorderRadius chipBorder = BorderRadius.circular(chip);
  static final BorderRadius pillBorder = BorderRadius.circular(pill);
}
