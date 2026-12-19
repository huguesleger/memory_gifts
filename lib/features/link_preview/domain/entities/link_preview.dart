import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

class LinkPreview extends Equatable {
  const LinkPreview({
    required this.url,
    required this.title,
    required this.price,
    required this.image,
  });

  final String url;
  final Option<String> title;
  final Option<double> price;
  final Option<Uint8List> image;

  bool get isEmpty => title.isNone() && price.isNone() && image.isNone();

  @override
  List<Object?> get props => [url, title, price, image];
}
