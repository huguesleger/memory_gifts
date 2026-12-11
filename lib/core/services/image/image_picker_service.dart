import 'dart:typed_data';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:fpdart/fpdart.dart';
import 'package:image_picker/image_picker.dart';
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/core/failures/failure_mapper.dart';

sealed class PhotoSource {
  const PhotoSource();
}

class CameraSource extends PhotoSource {
  const CameraSource();
}

class GallerySource extends PhotoSource {
  const GallerySource();
}

class ImagePickerService {
  ImagePickerService() : this.using(ImagePicker());

  ImagePickerService.using(this._picker);

  final ImagePicker _picker;

  static const int avatarWidth = 512;
  static const int giftWidth = 1280;

  TaskEither<Failure, Option<Uint8List>> pick(
    PhotoSource source, {
    required int maxWidth,
  }) =>
      TaskEither.tryCatch(
        () async {
          final file = Option.fromNullable(
            await _picker.pickImage(
              source: switch (source) {
                CameraSource() => ImageSource.camera,
                GallerySource() => ImageSource.gallery,
              },
            ),
          );
          return file.match(
            () async => const None(),
            (file) async => Option.fromNullable(
              await FlutterImageCompress.compressWithFile(
                file.path,
                minWidth: maxWidth,
                minHeight: maxWidth,
                quality: 82,
              ),
            ),
          );
        },
        (error, _) => mapError(error),
      );
}
