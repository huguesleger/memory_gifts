import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:memory_gifts/core/theme/app_colors.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';
import 'package:memory_gifts/features/gift_detail/presentation/model/detail_texts.dart';

List<InlineSpan> reservationDetails(Gift gift) => [
  ...gift.price.match(
    () => const <InlineSpan>[],
    (price) => [
      TextSpan(
        text: priceLabel(price),
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          color: AppColors.ink,
        ),
      ),
    ],
  ),
  ...gift.url.match(
    () => const <InlineSpan>[],
    (url) => [
      if (gift.price.isSome()) const TextSpan(text: '  ·  '),
      const WidgetSpan(
        alignment: PlaceholderAlignment.middle,
        child: Icon(LucideIcons.link, size: 15, color: AppColors.ink2),
      ),
      TextSpan(text: ' ${siteLabel(url)}'),
    ],
  ),
];
