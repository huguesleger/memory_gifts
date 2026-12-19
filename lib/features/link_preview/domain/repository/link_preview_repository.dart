import 'package:fpdart/fpdart.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/link_preview.dart';

abstract class LinkPreviewRepository {
  TaskEither<Failure, LinkPreview> preview(String url);
}
