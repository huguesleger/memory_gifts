import 'package:flutter/painting.dart';
import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';

const Map<String, Color> colorCatalog = {
  'navy': Color(0xFF1F3A5F),
  'sky': Color(0xFF8EC5F0),
  'forest': Color(0xFF2E6B4F),
  'khaki': Color(0xFF8A8A5C),
  'camel': Color(0xFFC8A27C),
  'beige': Color(0xFFE8D9C0),
  'black': Color(0xFF1E1D24),
  'grey': Color(0xFF9CA3AF),
  'white': Color(0xFFF7F7F7),
  'red': Color(0xFFD64545),
  'burgundy': Color(0xFF7A1F3D),
  'pink': Color(0xFFF2A7C3),
  'lavender': Color(0xFFB9A6E8),
  'mustard': Color(0xFFE0B13A),
  'orange': Color(0xFFE8804A),
  'gold': Color(0xFFC9A44C),
};

Option<Color> catalogColor(String key) =>
    Option.fromNullable(colorCatalog[key]);

String colorName(String key) =>
    Option.fromNullable(t.usefulInfo.colorNames[key]).getOrElse(() => key);
