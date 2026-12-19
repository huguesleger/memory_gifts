sealed class LinkPreviewStatus {
  const LinkPreviewStatus();

  bool get isLoading => this is PreviewLoading;

  bool get titleFilled => switch (this) {
    PreviewDone(:final titleFilled) => titleFilled,
    NoPreview() || PreviewLoading() || PreviewFailed() => false,
  };

  bool get priceFilled => switch (this) {
    PreviewDone(:final priceFilled) => priceFilled,
    PreviewFailed(:final priceFilled) => priceFilled,
    NoPreview() || PreviewLoading() => false,
  };
}

final class NoPreview extends LinkPreviewStatus {
  const NoPreview();
}

final class PreviewLoading extends LinkPreviewStatus {
  const PreviewLoading();
}

final class PreviewDone extends LinkPreviewStatus {
  const PreviewDone({required this.titleFilled, required this.priceFilled});

  @override
  final bool titleFilled;
  @override
  final bool priceFilled;
}

final class PreviewFailed extends LinkPreviewStatus {
  const PreviewFailed({this.priceFilled = false});

  @override
  final bool priceFilled;
}
