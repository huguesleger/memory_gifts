import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:memory_gifts/features/share/domain/shared_text.dart';
import 'package:memory_gifts/core/i18n/translations.g.dart';
import 'package:memory_gifts/core/util/navigation/app_navigator.dart';
import 'package:memory_gifts/core/widgets/feedback/show_info.dart';
import 'package:memory_gifts/features/gift_form/presentation/gift_form_page_route.dart';
import 'package:memory_gifts/features/link_preview/domain/entities/shared_link.dart';
import 'package:memory_gifts/features/profile/domain/entities/app_user.dart';
import 'package:memory_gifts/features/share/domain/share_repository.dart';

class ShareListener extends StatefulWidget {
  const ShareListener({super.key, required this.user, required this.child});

  final AppUser user;
  final Widget child;

  @override
  State<ShareListener> createState() => _ShareListenerState();
}

class _ShareListenerState extends State<ShareListener> {
  late final ShareRepository _repository = context.read<ShareRepository>();
  late final StreamSubscription<void> _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = _repository.shareReceived.listen((_) => _take());
    _take();
  }

  Future<Unit> _take() => _repository.takeSharedText().run().then(
    (shared) => shared.match(() => unit, _open),
  );

  Unit _open(SharedText shared) => readShare(shared.text, shared.subject).match(
    () => Option.fromNullable(appNavigatorKey.currentContext).match(
      () => unit,
      (context) {
        showInfo(context, t.giftForm.noLinkShared);
        return unit;
      },
    ),
    (link) => Option.fromNullable(appNavigatorKey.currentState).match(
      () => unit,
      (navigator) {
        navigator.push(
          MaterialPageRoute<void>(
            builder: (_) =>
                GiftFormPageRoute(user: widget.user, sharedLink: Some(link)),
          ),
        );
        return unit;
      },
    ),
  );

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
