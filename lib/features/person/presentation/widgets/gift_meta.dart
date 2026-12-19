import 'package:flutter/material.dart';
import 'package:fpdart/fpdart.dart';
import 'package:intl/intl.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/theme/app_typo.dart';
import 'package:memory_gifts/features/gift/domain/entities/gift.dart';

class GiftMeta extends StatelessWidget {
  const GiftMeta({super.key, required this.gift});

  static final NumberFormat _price = NumberFormat('#,##0.##', 'fr_FR');

  final Gift gift;

  Option<String> get _source => gift.url
      .flatMap((url) => Option.fromNullable(Uri.tryParse(url)))
      .map((uri) => uri.host.replaceFirst('www.', ''))
      .filter((host) => host.isNotEmpty)
      .alt(() => gift.note.map((_) => t.person.note));

  @override
  Widget build(BuildContext context) {
    final parts = [
      ...gift.price.match(
        () => const <String>[],
        (price) => ['${_price.format(price)} €'],
      ),
      ..._source.match(() => const <String>[], (source) => [source]),
    ];
    return parts.isEmpty
        ? const SizedBox.shrink()
        : Text(
            parts.join(' · '),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypo.body.copyWith(fontSize: 15),
          );
  }
}
