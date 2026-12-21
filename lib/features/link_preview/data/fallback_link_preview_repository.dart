import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/link_preview.dart';
import 'package:memory_gifts/features/link_preview/domain/repository/link_preview_repository.dart';

class FallbackLinkPreviewRepository extends LinkPreviewRepository {
  FallbackLinkPreviewRepository({
    required LinkPreviewRepository primary,
    required LinkPreviewRepository fallback,
  }) : _primary = primary,
       _fallback = fallback;

  final LinkPreviewRepository _primary;
  final LinkPreviewRepository _fallback;

  @override
  TaskEither<Failure, LinkPreview> preview(String url) => _primary
      .preview(url)
      .flatMap(
        (first) => first.title.isSome()
            ? TaskEither.of(first)
            : _fallback
                  .preview(url)
                  .map((second) => _merge(first, second))
                  .alt(() => TaskEither.of(first)),
      )
      .alt(() => _fallback.preview(url));

  LinkPreview _merge(LinkPreview first, LinkPreview second) => LinkPreview(
    url: first.url,
    title: second.title.alt(() => first.title),
    price: first.price.alt(() => second.price),
    image: first.image.alt(() => second.image),
  );
}
