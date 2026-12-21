import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

final RegExp _link = RegExp(r'https?://[^\s<>"]+', caseSensitive: false);
final RegExp _bareLink = RegExp(
  r'^(?:www\.)?[a-z0-9-]+(?:\.[a-z0-9-]+)+(?:/\S*)?$',
  caseSensitive: false,
);
final RegExp _separator = RegExp(r'\s+[-|–—]\s+');
final RegExp _lead = RegExp(r'^[^:]*:\s+');
const int _maxTitleLength = 150;
final RegExp _reference = RegExp(r'^(?=.*\d)[A-Z0-9/.\-]{5,}$');
const Map<String, String> _entities = {
  '&quot;': '"',
  '&#34;': '"',
  '&apos;': "'",
  '&#39;': "'",
  '&amp;': '&',
  '&nbsp;': ' ',
};

String _decodeEntities(String text) => _entities.entries.fold(
  text,
  (decoded, entry) => decoded.replaceAll(entry.key, entry.value),
);

class SharedLink extends Equatable {
  const SharedLink({required this.url, this.title = const None()});

  final String url;
  final Option<String> title;

  @override
  List<Object?> get props => [url, title];
}

Option<SharedLink> readShare(String text, Option<String> subject) =>
    extractLink(text)
        .alt(() => subject.flatMap(extractLink))
        .map(
          (url) => SharedLink(
            url: url,
            title: subject
                .flatMap((value) => cleanTitle(value, url))
                .alt(() => cleanTitle(text, url))
                .alt(() => _slugTitle(url)),
          ),
        );

Option<String> cleanTitle(String text, String url) {
  final brand = _brand(url);
  final raw = _decodeEntities(
    text,
  ).replaceAll(_link, ' ').replaceAll(RegExp(r'\s+'), ' ');
  final withoutLead =
      Option.fromNullable(
        _lead.stringMatch(raw),
      ).filter((lead) => lead.toLowerCase().contains(brand)).isSome()
      ? raw.replaceFirst(_lead, '')
      : raw;
  final parts = withoutLead.split(_separator);
  final withoutSite =
      parts.length > 1 && parts.last.toLowerCase().contains(brand)
      ? parts.sublist(0, parts.length - 1)
      : parts;
  final kept = withoutSite.length > 1 && _reference.hasMatch(withoutSite.last)
      ? withoutSite.sublist(0, withoutSite.length - 1)
      : withoutSite;
  final title = kept
      .join(' - ')
      .replaceAll(RegExp(r'^[\s:,.\-–—|]+|[\s:,\-–—|]+$'), '');
  return Option.of(title)
      .filter((value) => value.length >= 3 && !_bareLink.hasMatch(value))
      .map(
        (value) => value.length > _maxTitleLength
            ? value.substring(0, _maxTitleLength).trim()
            : value,
      );
}

Option<String> _slugTitle(String url) =>
    Option.tryCatch(() => Uri.parse(url).pathSegments)
        .map(
          (segments) => segments
              .map((segment) => Uri.decodeComponent(segment))
              .map((segment) => segment.replaceFirst(_extension, ''))
              .map((segment) => segment.split(_slugSeparator))
              .where(_looksLikeName)
              .toList(),
        )
        .flatMap(
          (candidates) => Option.of(candidates)
              .filter((list) => list.isNotEmpty)
              .map(
                (list) => list.reduce(
                  (best, words) => words.length > best.length ? words : best,
                ),
              ),
        )
        .map((words) => words.join(' '))
        .map((title) => title[0].toUpperCase() + title.substring(1))
        .filter((title) => title.length <= _maxTitleLength);

final RegExp _extension = RegExp(r'\.(html?|php|aspx?)$', caseSensitive: false);
final RegExp _slugSeparator = RegExp(r'[-_+]+');
final RegExp _twoLetters = RegExp(r'\p{L}.*\p{L}', unicode: true);

bool _looksLikeName(List<String> words) =>
    words.where((word) => word.isNotEmpty).length >= 3 &&
    words.where(_twoLetters.hasMatch).length >= 2 &&
    words.every((word) => word.isNotEmpty);

String _brand(String url) => Option.tryCatch(() => Uri.parse(url).host)
    .map((host) => host.replaceFirst(RegExp(r'^www\.'), '').split('.'))
    .map(
      (labels) => labels.length > 1 ? labels[labels.length - 2] : labels.first,
    )
    .map((brand) => brand.toLowerCase())
    .getOrElse(() => '\u0000');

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
