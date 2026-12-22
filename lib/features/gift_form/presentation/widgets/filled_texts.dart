import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/features/gift_form/presentation/model/link_preview_status.dart';

List<String> _filledParts(LinkPreviewStatus preview) => [
  if (preview.photoFilled) t.giftForm.filledPhoto,
  if (preview.titleFilled) t.giftForm.filledTitle,
  if (preview.priceFilled) t.giftForm.filledPrice,
];

bool hasFilled(LinkPreviewStatus preview) => _filledParts(preview).isNotEmpty;

String filledTitle(LinkPreviewStatus preview) =>
    switch (_filledParts(preview)) {
      [_] when preview.photoFilled => t.giftForm.filledPhotoOnly,
      [_] when preview.titleFilled => t.giftForm.filledTitleOnly,
      [_] => t.giftForm.filledPriceOnly,
      final parts => _capitalized(
        t.giftForm.filledMany(
          items:
              '${parts.sublist(0, parts.length - 1).join(', ')} '
              '${t.giftForm.and} ${parts.last}',
        ),
      ),
    };

String _capitalized(String text) =>
    text.isEmpty ? text : '${text[0].toUpperCase()}${text.substring(1)}';

String filledHint(LinkPreviewStatus preview) => _filledParts(preview).length > 1
    ? t.giftForm.checkMany
    : t.giftForm.checkOne;
