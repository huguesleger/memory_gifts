import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:memory_gifts/core/failures/failure.dart';
import 'package:memory_gifts/features/link_preview/data/page_meta.dart';
import 'package:memory_gifts/features/link_preview/data/page_meta_script.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/link_preview.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';
import 'package:memory_gifts/features/link_preview/domain/repository/link_preview_repository.dart';

class WebViewLinkPreviewRepository extends LinkPreviewRepository {
  static const Duration _pageTimeout = Duration(seconds: 15);
  static const Duration _pollEvery = Duration(milliseconds: 700);
  static const Duration _imageTimeout = Duration(seconds: 6);
  static const int _maxImageBytes = 3 * 1024 * 1024;

  @override
  TaskEither<Failure, LinkPreview> preview(String url) =>
      TaskEither<Failure, PageMeta>.tryCatch(
            () => _readPage(url),
            (error, _) => NetworkFailure('Page illisible : $error'),
          )
          .filterOrElse(
            (meta) => meta.title.isSome(),
            (_) => const NetworkFailure('Aucun titre dans la page'),
          )
          .flatMap(
            (meta) => meta.imageUrl
                .match(
                  () => Task.of(const Option<Uint8List>.none()),
                  _downloadImage,
                )
                .map(
                  (image) => LinkPreview(
                    url: url,
                    title: meta.title.flatMap(
                      (title) => cleanTitle(title, url),
                    ),
                    price: meta.price,
                    image: image,
                  ),
                )
                .toTaskEither(),
          );

  Future<PageMeta> _readPage(String url) {
    final found = Completer<PageMeta>();
    final view = HeadlessInAppWebView(
      initialUrlRequest: URLRequest(url: WebUri(url)),
      initialSettings: InAppWebViewSettings(
        javaScriptEnabled: true,
        mediaPlaybackRequiresUserGesture: true,
      ),
    );
    final timer = Timer.periodic(_pollEvery, (_) => _poll(view, found));
    return view
        .run()
        .then((_) => found.future.timeout(_pageTimeout))
        .whenComplete(() {
          timer.cancel();
          view.dispose();
        });
  }

  Future<Unit> _poll(HeadlessInAppWebView view, Completer<PageMeta> found) =>
      Option.fromNullable(view.webViewController).match(
        () => Future.value(unit),
        (controller) => controller
            .evaluateJavascript(source: pageMetaScript)
            .then(PageMeta.fromScript)
            .then((meta) {
              if (meta.title.isSome() && !found.isCompleted) {
                found.complete(meta);
              }
              return unit;
            })
            .catchError((Object _) => unit),
      );

  Task<Option<Uint8List>> _downloadImage(String imageUrl) => Task(
    () => http
        .get(Uri.parse(imageUrl), headers: {'accept': 'image/*'})
        .timeout(_imageTimeout)
        .then<Option<Uint8List>>(
          (response) => Option.of(response)
              .filter((r) => r.statusCode == 200)
              .filter(
                (r) => (r.headers['content-type'] ?? '').startsWith('image/'),
              )
              .filter((r) => !(r.headers['content-type'] ?? '').contains('svg'))
              .filter((r) => r.bodyBytes.length <= _maxImageBytes)
              .map((r) => r.bodyBytes),
        )
        .catchError((Object _) => const Option<Uint8List>.none()),
  );
}
