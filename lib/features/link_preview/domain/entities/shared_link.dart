import 'package:fpdart/fpdart.dart';

final RegExp _link = RegExp(r'https?://[^\s<>"]+', caseSensitive: false);
final RegExp _bareLink = RegExp(
  r'^(?:www\.)?[a-z0-9-]+(?:\.[a-z0-9-]+)+(?:/\S*)?$',
  caseSensitive: false,
);

Option<String> extractLink(String text) => Option.fromNullable(
  _link.firstMatch(text)?.group(0),
).map(_trimPunctuation).alt(() => _bare(text.trim()));

Option<String> _bare(String text) => Option.of(
  text,
).filter((value) => _bareLink.hasMatch(value)).map((value) => 'https://$value');

String _trimPunctuation(String url) =>
    url.replaceFirst(RegExp(r'[.,;:!?)\]»]+$'), '');

String displayLink(String url) => url
    .replaceFirst(RegExp(r'^https?://', caseSensitive: false), '')
    .replaceFirst(RegExp(r'^www\.'), '');
