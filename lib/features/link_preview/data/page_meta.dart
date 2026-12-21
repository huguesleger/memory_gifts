import 'dart:convert';

import 'package:fpdart/fpdart.dart';

class PageMeta {
  const PageMeta({
    required this.title,
    required this.imageUrl,
    required this.price,
  });

  factory PageMeta.fromScript(Object? raw) => Option.of(raw)
      .filter((value) => value is String)
      .flatMap((value) => Option.tryCatch(() => jsonDecode(value as String)))
      .filter((json) => json is Map<String, dynamic>)
      .map((json) => json as Map<String, dynamic>)
      .match(
        () => const PageMeta(title: None(), imageUrl: None(), price: None()),
        (json) => PageMeta(
          title: _text(json['title']),
          imageUrl: _text(json['image']),
          price: _text(json['price']).flatMap(parsePrice),
        ),
      );

  final Option<String> title;
  final Option<String> imageUrl;
  final Option<double> price;
}

Option<String> _text(Object? value) =>
    value is String && value.trim().isNotEmpty
    ? Some(value.replaceAll(RegExp(r'\s+'), ' ').trim())
    : const None();

Option<double> parsePrice(String raw) {
  final compact = raw.replaceAll(RegExp(r'[^\d.,]'), '');
  final normalized = RegExp(r',\d{1,2}$').hasMatch(compact)
      ? compact.replaceAll('.', '').replaceFirst(',', '.')
      : compact.replaceAll(',', '');
  return Option.fromNullable(double.tryParse(normalized))
      .filter((price) => price > 0 && price < 1000000)
      .map((price) => (price * 100).roundToDouble() / 100);
}
